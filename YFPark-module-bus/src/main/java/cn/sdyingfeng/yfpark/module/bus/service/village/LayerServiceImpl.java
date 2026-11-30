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
import cn.sdyingfeng.yfpark.framework.datapermission.core.annotation.DataPermission;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.LayerPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.LayerRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.LayerSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.LayerDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.RoomDO;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.LayerMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.RoomMapper;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;
import org.springframework.validation.annotation.Validated;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import static cn.sdyingfeng.yfpark.framework.common.exception.util.ServiceExceptionUtil.exception;
import static cn.sdyingfeng.yfpark.module.bus.enums.ErrorCodeConstants.LAYER_NOT_EXISTS;

/**
 * 项目楼层 Service 实现类
 */
@Service
@Validated
public class LayerServiceImpl implements LayerService {

    @Resource
    private LayerMapper layerMapper;

    @Resource
    private RoomMapper roomMapper;

    @Override
    public Long createLayer(LayerSaveReqVO createReqVO) {
        // 校验同楼栋下名称、编号唯一
        isCheck(createReqVO);
        LayerDO layer = BeanUtils.toBean(createReqVO, LayerDO.class);
        layer.setLayerCode(UniqueIdGenerator.generateUUID32());
        layerMapper.insert(layer);
        return layer.getId();
    }

    /**
     * 校验同一楼栋下楼层名称、楼层编号不可重复
     */
    private void isCheck(LayerSaveReqVO layerSaveReqVO) {
        LambdaQueryWrapperX<LayerDO> nameWrapper = new LambdaQueryWrapperX<>();
        nameWrapper.eq(LayerDO::getLayerName, layerSaveReqVO.getLayerName());
        nameWrapper.eq(LayerDO::getBuildId, layerSaveReqVO.getBuildId());
        if (layerSaveReqVO.getId() != null) {
            nameWrapper.apply("id!='" + layerSaveReqVO.getId() + "'");
        }
        if (layerMapper.exists(nameWrapper)) {
            throw new ServiceException(501, "当前楼宇下已存在【" + layerSaveReqVO.getLayerName() + "】楼层名称");
        }

        LambdaQueryWrapperX<LayerDO> numberWrapper = new LambdaQueryWrapperX<>();
        numberWrapper.eq(LayerDO::getLayerNumber, layerSaveReqVO.getLayerNumber());
        numberWrapper.eq(LayerDO::getBuildId, layerSaveReqVO.getBuildId());
        if (layerSaveReqVO.getId() != null) {
            numberWrapper.apply("id!='" + layerSaveReqVO.getId() + "'");
        }
        if (layerMapper.exists(numberWrapper)) {
            throw new ServiceException(501, "当前楼宇下已存在【" + layerSaveReqVO.getLayerNumber() + "】楼层编号");
        }
    }

    @Override
    public void updateLayer(LayerSaveReqVO updateReqVO) {
        isCheck(updateReqVO);
        validateLayerExists(updateReqVO.getId());
        layerMapper.updateById(BeanUtils.toBean(updateReqVO, LayerDO.class));
    }

    @Override
    public void deleteLayer(Long id) {
        // 楼层下存在已出租房屋时禁止删除
        Long rentedCount = roomMapper.selectCount(new LambdaQueryWrapper<RoomDO>()
                .eq(RoomDO::getLayerId, id)
                .eq(RoomDO::getRoomStatus, 30));
        if (rentedCount != null && rentedCount > 0) {
            throw new ServiceException(501, "当前楼层下存在已出租房屋,删除失败!");
        }
        // 删除楼层与楼层下房间
        layerMapper.deleteById(id);
        roomMapper.delete(new LambdaQueryWrapper<RoomDO>().eq(RoomDO::getLayerId, id));
    }

    private void validateLayerExists(Long id) {
        if (id == null || layerMapper.selectById(id) == null) {
            throw exception(LAYER_NOT_EXISTS);
        }
    }

    @Override
    public LayerDO getLayer(Long id) {
        return layerMapper.selectById(id);
    }

    @Override
    public PageResult<LayerDO> getLayerPage(LayerPageReqVO pageReqVO) {
        return layerMapper.selectPage(pageReqVO);
    }

    @Override
    public List<LayerRespVO> getLayerList(LayerPageReqVO pageReqVO) {
        PageResult<LayerDO> pageResult = layerMapper.selectPage(pageReqVO);
        if (pageResult == null || CollUtil.isEmpty(pageResult.getList())) {
            return new ArrayList<>();
        }
        List<LayerRespVO> layerRespVOS = BeanUtils.toBean(pageResult.getList(), LayerRespVO.class);
        for (LayerRespVO layerRespVO : layerRespVOS) {
            // 统计楼层下有效房间的房间数、计租面积及各类状态
            List<RoomDO> roomDOList = roomMapper.selectList(new LambdaQueryWrapper<RoomDO>()
                    .eq(RoomDO::getLayerId, layerRespVO.getId())
                    .eq(RoomDO::getStatus, 1)
                    .eq(RoomDO::getBuildId, layerRespVO.getBuildId())
                    .eq(RoomDO::getVillageId, layerRespVO.getVillageId()));
            layerRespVO.setRoomCount(roomDOList.size());
            layerRespVO.setHaveRoom(!roomDOList.isEmpty());

            BigDecimal rentalArea = roomDOList.stream().filter(room -> room.getRentalArea() != null)
                    .map(RoomDO::getRentalArea).reduce(BigDecimal.ZERO, BigDecimal::add);
            layerRespVO.setRentalArea(rentalArea);

            layerRespVO.setIsLock(0);
            long roomIsLock = roomDOList.stream().filter(room -> Integer.valueOf(1).equals(room.getIsLock())).count();
            if (!roomDOList.isEmpty() && roomIsLock == roomDOList.size()) {
                layerRespVO.setIsLock(1);
            }

            layerRespVO.setRoomStatus20(0);
            long roomStatus20 = roomDOList.stream().filter(room -> Integer.valueOf(20).equals(room.getRoomStatus())).count();
            if (!roomDOList.isEmpty() && roomStatus20 == roomDOList.size()) {
                layerRespVO.setRoomStatus20(1);
            }

            layerRespVO.setRoomStatus30(0);
            long roomStatus30 = roomDOList.stream().filter(room -> Integer.valueOf(30).equals(room.getRoomStatus())).count();
            if (!roomDOList.isEmpty() && roomStatus30 == roomDOList.size()) {
                layerRespVO.setRoomStatus30(1);
            }
        }
        return layerRespVOS;
    }

    @Override
    @DataPermission(enable = false)
    public List<LayerRespVO> getLayerListWithoutLogin(LayerPageReqVO pageReqVO) {
        List<LayerDO> layerDOList = layerMapper.selectList(new LambdaQueryWrapperX<LayerDO>()
                .eq(LayerDO::getBuildId, pageReqVO.getBuildId()));
        return BeanUtils.toBean(layerDOList, LayerRespVO.class);
    }

    @Override
    @DataPermission(enable = false)
    public Map<Long, String> getLayerNameMapByIds(List<Long> ids) {
        if (CollUtil.isEmpty(ids)) {
            return new HashMap<>();
        }
        List<LayerDO> layers = layerMapper.selectByIds(ids);
        if (CollUtil.isEmpty(layers)) {
            return new HashMap<>();
        }
        return layers.stream().filter(layer -> layer.getLayerName() != null)
                .collect(Collectors.toMap(LayerDO::getId, LayerDO::getLayerName));
    }
}
