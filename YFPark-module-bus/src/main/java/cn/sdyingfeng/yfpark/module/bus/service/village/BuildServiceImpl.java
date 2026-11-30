/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.service.village;

import cn.hutool.core.collection.CollUtil;
import cn.sdyingfeng.yfpark.framework.common.exception.ServiceException;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.module.bus.framework.utils.UniqueIdGenerator;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.BuildPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.BuildRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.BuildSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.BuildDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.LayerDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.RoomDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.VillageDO;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.BuildMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.LayerMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.RoomMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.VillageMapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import jakarta.annotation.Resource;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.validation.annotation.Validated;

import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import static cn.sdyingfeng.yfpark.framework.common.exception.util.ServiceExceptionUtil.exception;
import static cn.sdyingfeng.yfpark.module.bus.enums.ErrorCodeConstants.BUILD_NOT_EXISTS;
import static cn.sdyingfeng.yfpark.module.bus.enums.ErrorCodeConstants.VILLAGE_NOT_EXISTS;

/**
 * 项目楼栋 Service 实现类
 */
@Slf4j
@Service
@Validated
public class BuildServiceImpl implements BuildService {

    @Resource
    private BuildMapper buildMapper;

    @Resource
    private VillageMapper villageMapper;

    @Resource
    private LayerMapper layerMapper;

    @Resource
    private RoomMapper roomMapper;

    @Override
    public Long createBuild(BuildSaveReqVO createReqVO) {
        // 校验项目存在（园区可为空）
        if (createReqVO.getVillageId() != null) {
            VillageDO villageDO = villageMapper.selectById(createReqVO.getVillageId());
            if (villageDO == null) {
                throw exception(VILLAGE_NOT_EXISTS);
            }
        }
        BuildDO build = BeanUtils.toBean(createReqVO, BuildDO.class);
        build.setBuildCode(UniqueIdGenerator.generateUUID32());
        buildMapper.insert(build);
        return build.getId();
    }

    @Override
    public void updateBuild(BuildSaveReqVO updateReqVO) {
        // 校验存在
        validateBuildExists(updateReqVO.getId());
        buildMapper.updateById(BeanUtils.toBean(updateReqVO, BuildDO.class));
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void deleteBuild(Long id) {
        // 校验存在
        validateBuildExists(id);
        // 存在已出租房屋时禁止删除
        Long rentedCount = roomMapper.selectCount(new LambdaQueryWrapper<RoomDO>()
                .eq(RoomDO::getBuildId, id)
                .eq(RoomDO::getRoomStatus, 30));
        if (rentedCount != null && rentedCount > 0) {
            throw new ServiceException(501, "当前楼宇下存在已出租房屋,删除失败!");
        }
        // 删除楼栋、楼层与房间
        buildMapper.deleteById(id);
        layerMapper.delete(new LambdaQueryWrapper<LayerDO>().eq(LayerDO::getBuildId, id));
        roomMapper.delete(new LambdaQueryWrapper<RoomDO>().eq(RoomDO::getBuildId, id));
    }

    private void validateBuildExists(Long id) {
        if (id == null || buildMapper.selectById(id) == null) {
            throw exception(BUILD_NOT_EXISTS);
        }
    }

    @Override
    public BuildRespVO getBuild(Long id) {
        BuildDO buildDO = buildMapper.selectById(id);
        if (buildDO == null) {
            return null;
        }
        BuildRespVO buildRespVO = BeanUtils.toBean(buildDO, BuildRespVO.class);
        VillageDO villageDO = villageMapper.selectById(buildDO.getVillageId());
        if (villageDO != null) {
            buildRespVO.setVillageName(villageDO.getName());
        }
        return buildRespVO;
    }

    @Override
    public PageResult<BuildDO> getBuildPage(BuildPageReqVO pageReqVO) {
        return buildMapper.selectPage(pageReqVO);
    }

    @Override
    public PageResult<BuildRespVO> getBuildVOPage(BuildPageReqVO pageReqVO) {
        PageResult<BuildDO> pageResult = buildMapper.selectPage(pageReqVO);
        PageResult<BuildRespVO> voPageResult = BeanUtils.toBean(pageResult, BuildRespVO.class);
        if (CollUtil.isEmpty(voPageResult.getList())) {
            return voPageResult;
        }
        // 批量填充项目名称
        List<Long> villageIds = voPageResult.getList().stream()
                .map(BuildRespVO::getVillageId).filter(java.util.Objects::nonNull).distinct().collect(Collectors.toList());
        if (CollUtil.isNotEmpty(villageIds)) {
            Map<Long, String> villageNameMap = villageMapper.selectBatchIds(villageIds).stream()
                    .collect(Collectors.toMap(VillageDO::getId, VillageDO::getName));
            voPageResult.getList().forEach(item -> item.setVillageName(villageNameMap.get(item.getVillageId())));
        }
        return voPageResult;
    }

    @Override
    public List<BuildDO> getBatchBuildList(String villageIds) {
        LambdaQueryWrapperX<BuildDO> queryWrapperX = new LambdaQueryWrapperX<>();
        queryWrapperX.in(BuildDO::getVillageId, Arrays.asList(villageIds.split(",")));
        return buildMapper.selectList(queryWrapperX);
    }
}
