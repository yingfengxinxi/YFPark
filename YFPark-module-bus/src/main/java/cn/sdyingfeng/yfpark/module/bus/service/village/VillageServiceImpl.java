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
import cn.hutool.core.util.ObjectUtil;
import cn.hutool.core.util.StrUtil;
import cn.sdyingfeng.yfpark.framework.common.exception.ServiceException;
import cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.module.bus.framework.utils.UniqueIdGenerator;
import cn.sdyingfeng.yfpark.module.bus.framework.utils.Tools;
import cn.sdyingfeng.yfpark.framework.common.util.json.JsonUtils;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.framework.datapermission.core.annotation.DataPermission;
import cn.sdyingfeng.yfpark.framework.datapermission.core.util.DataPermissionUtils;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.framework.security.core.util.SecurityFrameworkUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.*;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.countNum.CountDataVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.countNum.ProjectOverviewVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.villagebuild.*;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.*;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.*;
import cn.sdyingfeng.yfpark.module.system.api.dept.DeptApi;
import cn.sdyingfeng.yfpark.module.system.api.dept.dto.DeptRespDTO;
import cn.sdyingfeng.yfpark.module.system.api.user.AdminUserApi;
import cn.sdyingfeng.yfpark.module.system.api.user.dto.AdminUserRespDTO;
import cn.hutool.core.util.StrUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import jakarta.annotation.Resource;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.compress.utils.Lists;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.annotation.Lazy;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.validation.annotation.Validated;

import java.math.BigDecimal;
import java.util.*;
import java.util.concurrent.atomic.AtomicReference;
import java.util.stream.Collectors;

import static cn.sdyingfeng.yfpark.framework.common.exception.util.ServiceExceptionUtil.exception;
import static cn.sdyingfeng.yfpark.module.bus.enums.ErrorCodeConstants.*;

/**
 * 社区 Service 实现类
 */
@Service
@Validated
@Slf4j
public class VillageServiceImpl implements VillageService {

    @Resource
    private VillageMapper villageMapper;
    @Resource
    private ZoneMapper zoneMapper;
    @Resource
    private BuildMapper buildMapper;
    @Resource
    private LayerMapper layerMapper;
    @Resource
    private RoomMapper roomMapper;
    @Resource
    private VillageCollectionMapper villageCollectionMapper;
    @Autowired
    @Lazy
    private VillageServiceImpl thisService;
    @Autowired
    private AdminUserApi adminUserApi;
    @Autowired
    private DeptApi deptApi;


    /**
     * @param createReqVO
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public Long createVillage(VillageSaveReqVO createReqVO) throws Exception {
        thisService.isCheckVillageName(createReqVO.getName(), createReqVO.getId());
        // 插入
        VillageDO village = BeanUtils.toBean(createReqVO, VillageDO.class);
        // 判断是否有经纬度信息，如果有，则刷新trafficInfo / streetCode；地图失败不阻断保存
        refreshMapInfo(village);
        village.setVillageCode(UniqueIdGenerator.generateUUID32());
        // 业态为空时给默认值，避免 village.type 非空约束导致插入失败
        if (StrUtil.isBlank(village.getType())) {
            village.setType("0");
        }
        villageMapper.insert(village);
        // 返回
        return village.getId();
    }

    /**
     * 校验园区名称是否存在
     *
     * @param name
     * @param id
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Transactional(rollbackFor = Exception.class)
    public void isCheckVillageName(String name, Long id) throws Exception {
        LambdaQueryWrapper<VillageDO> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(VillageDO::getName, name);
        if (id != null) {
            queryWrapper.ne(VillageDO::getId, id);
        }
        boolean exists = villageMapper.exists(queryWrapper);
        if (exists) {
            throw new ServiceException(501, "当前项目名称已存在");
        }

    }

    /**
     * @param updateReqVO
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void updateVillage(VillageSaveReqVO updateReqVO) throws Exception {

        thisService.isCheckVillageName(updateReqVO.getName(), updateReqVO.getId());

        // 校验存在
        thisService.validateVillageExists(updateReqVO.getId());

        // 更新
        VillageDO updateObj = BeanUtils.toBean(updateReqVO, VillageDO.class);
        // 判断是否有经纬度信息，如果有，则刷新trafficInfo / streetCode；地图失败时保留数据库旧值
        refreshMapInfo(updateObj);
        villageMapper.updateById(updateObj);

    }

    /**
     * @param id
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void deleteVillage(Long id) {
        // 校验存在
        VillageDO villageDO = villageMapper.selectById(id);
        if (villageDO == null) {
            throw exception(VILLAGE_NOT_EXISTS);
        }
        //根据项目ID查询房间号是否已出租
        LambdaQueryWrapperX<RoomDO> queryWrapperX = new LambdaQueryWrapperX<>();
        queryWrapperX.eq(RoomDO::getVillageId, id);
        queryWrapperX.eq(RoomDO::getRoomStatus, 30);
        List<RoomDO> roomDOList = roomMapper.selectList(queryWrapperX);
        if (CollUtil.isNotEmpty(roomDOList)) {
            throw new ServiceException(501, "当前园区下存在已出租房屋,删除失败!");
        }


        // 删除
        villageMapper.deleteById(id);
        //删除区域
        zoneMapper.delete(new LambdaQueryWrapper<ZoneDO>().eq(ZoneDO::getVillageId, id));
        //删除建筑
//        List<BuildDO> buildDOS = buildMapper.selectList( new LambdaQueryWrapper<BuildDO>().eq( BuildDO::getVillageId, id ) );
//        if(CollUtil.isNotEmpty(buildDOS)){
//            for (BuildDO buildDO : buildDOS) {
//                depApi.deleteDept(buildDO.getOrgId());
//            }
//        }
        buildMapper.delete(new LambdaQueryWrapper<BuildDO>().eq(BuildDO::getVillageId, id));
        //删除楼层
        layerMapper.delete(new LambdaQueryWrapper<LayerDO>().eq(LayerDO::getVillageId, id));
        //删除房间
        roomMapper.delete(new LambdaQueryWrapper<RoomDO>().eq(RoomDO::getVillageId, id));
        //删除部门
//        depApi.deleteDept(orgId);
    }

    /**
     * @param id
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    public void validateVillageExists(Long id) {
        if (villageMapper.selectById(id) == null) {
            throw exception(VILLAGE_NOT_EXISTS);
        }
    }

    /**
     * @param id
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public VillageDO getVillage(Long id) {
        VillageDO villageDO = villageMapper.selectById(id);
        extracted(villageDO);
        return villageDO;

    }

    @Override
    public VillageDO getByIdVillage(Long id) {
        return villageMapper.selectById(id);
    }


    /**
     * @param name
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public VillageDO getVillageName(String name) {
        LambdaQueryWrapper<VillageDO> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(VillageDO::getName, name);
        VillageDO villageDO = villageMapper.selectOne(queryWrapper);
        return villageDO;

    }

    /**
     * @param pageReqVO
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public PageResult<VillageDO> getVillagePage(VillagePageReqVO pageReqVO) {
        PageResult<VillageDO> villageDOPageResult = villageMapper.selectPage(pageReqVO);
        List<VillageDO> list = villageDOPageResult.getList();
        if (CollUtil.isNotEmpty(list)) {
            fillVillageStats(list);
        }
        return villageDOPageResult;
    }

    /**
     * 批量填充项目的面积与房间统计，避免按项目逐条查询房间表
     *
     * @param list 当前页项目列表
     */
    private void fillVillageStats(List<VillageDO> list) {
        List<Long> villageIds = list.stream().map(VillageDO::getId).toList();
        List<VillageRoomStatsDO> statsList = DataPermissionUtils.executeIgnore(() -> {
            return roomMapper.selectStatsByVillageIds(villageIds);
        });
        Map<Long, VillageRoomStatsDO> statsMap = new HashMap<>();
        for (VillageRoomStatsDO stats : statsList) {
            statsMap.put(stats.getVillageId(), stats);
        }
        for (VillageDO villageDO : list) {
            VillageRoomStatsDO stats = statsMap.get(villageDO.getId());
            if (stats == null) {
                continue;
            }
            villageDO.setManagementArea(formatNumber(stats.getManagementArea()));
            villageDO.setRentableArea(formatNumber(stats.getRentableArea()));
            villageDO.setRoomCount(stats.getRoomCount());
            villageDO.setRoomRentableCount(stats.getRoomRentableCount());
        }
    }

    /**
     * 单项目查询时填充面积与房间统计
     *
     * @param villageDO 项目
     */
    private void extracted(VillageDO villageDO) {
        VillageReqVO villageReqVO = new VillageReqVO();
        villageReqVO.setId(villageDO.getId());
        CountDataVO countDataVO = projectManage(villageReqVO);

        if (countDataVO != null) {
            if (countDataVO.getManagementArea() != null) {
                villageDO.setManagementArea(countDataVO.getManagementArea());
            }

            if (countDataVO.getRentableArea() != null) {
                villageDO.setRentableArea(countDataVO.getRentableArea());
            }
            if (countDataVO.getRoomCount() != null) {
                villageDO.setRoomCount(countDataVO.getRoomCount());
            }
            if (countDataVO.getRoomRentableCount() != null) {
                villageDO.setRoomRentableCount(Integer.valueOf(String.valueOf(countDataVO.getRoomRentableCount())));
            }
        }
    }

    /**
     * @return
     */
    @Override
    public List<VillageDO> getVisitorVillageList() {
        return DataPermissionUtils.executeIgnore(() -> {
            return villageMapper.selectList();
        });
    }

    /**
     * @param pageReqVO
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public PageResult<VillageDO> page(VillagePageReqVO pageReqVO) {
        return getVillagePage(pageReqVO);
    }

    /**
     * @param createReqVO
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public String saveVillage(VillageInsertReqVO createReqVO) {
        try {

            //校验项目名称是否存在
            thisService.isCheckVillageName(createReqVO.getName(), createReqVO.getId());

            if (CollUtil.isNotEmpty(createReqVO.getBuildList()) && createReqVO.getBuildList().size() > 3) {
                throw exception(NUMBER_OF_BUILDINGS);
            }

            VillageDO village = new VillageDO();
            village.setName(createReqVO.getName());
            village.setShortName(createReqVO.getShortName());
            village.setDescribe(createReqVO.getDescribe());
            village.setLogo(createReqVO.getLogo());
            village.setDistrictTxt(createReqVO.getDistrictTxt());
            village.setAddress(createReqVO.getAddress());
            village.setLng(createReqVO.getLng());
            village.setLat(createReqVO.getLat());
            village.setTagIdArr(createReqVO.getTagIdArr());
            village.setProvinceId(createReqVO.getProvinceId());
            village.setCityId(createReqVO.getCityId());
            village.setDistrictId(createReqVO.getDistrictId());
            village.setStreetId(createReqVO.getStreetId());
            village.setCommunityId(createReqVO.getCommunityId());
            village.setExtraConfig(createReqVO.getExtraConfig());
            village.setSort(createReqVO.getSort());
            village.setVrLink(createReqVO.getVrLink());
            village.setVideo(createReqVO.getVideo());
            village.setThreeDimensionalFile(createReqVO.getThreeDimensionalFile());
            village.setRoomStatusColor(createReqVO.getRoomStatusColor());
            village.setDimensionalBgImg(createReqVO.getDimensionalBgImg());
            village.setGroupType(createReqVO.getGroupType());
            village.setDetailText(createReqVO.getDetailText());
            // 经纬度保持传入值即可：OpenPark 未迁移地图能力，暂不刷新周边交通信息与街道编码
            //创建部门信息
//            DeptRespDTO deptRespDTO = new DeptRespDTO();
//            deptRespDTO.setName( createReqVO.getName() );
//            deptRespDTO.setParentId( 0L );
//            deptRespDTO.setStatus( 0 );
//            CommonResult<Long> dept = depApi.createDept( deptRespDTO );
//            if(dept.isError()){
//                throw new ServiceException(501, "项目部门创建失败");
//            }

//            village.setOrgId(dept.getData());
            village.setVillageCode(UniqueIdGenerator.generateUUID32());
            // 业态为空时给默认值，避免 village.type 非空约束导致插入失败
            if (StrUtil.isBlank(village.getType())) {
                village.setType("0");
            }
            int insert = villageMapper.insert(village);
            if (insert < 1) {
                throw exception(CREATE_A_PROJECT);
            }

            ZoneDO villageZone = new ZoneDO();
            villageZone.setVillageId(village.getId());
            villageZone.setZoneNumber(1L);
            villageZone.setZoneName("一区");
            villageZone.setSort(1);
            villageZone.setStatus(1);

            if (zoneMapper.insert(villageZone) > 0 && createReqVO.getBuildList() != null) {
                for (BuildList buildItem : createReqVO.getBuildList()) {
                    BuildDO villageBuild = new BuildDO();
                    villageBuild.setVillageId(village.getId());
                    villageBuild.setZoneId(villageZone.getId());
                    Long buildNumber = buildMapper.selectCount();
                    villageBuild.setBuildNumber(String.valueOf(buildNumber));
                    villageBuild.setBuildName(buildItem.getName());
                    villageBuild.setSort(buildItem.getSort());
                    villageBuild.setStatus(1);
                    villageBuild.setAddress(village.getAddress());
                    villageBuild.setLat(village.getLat());
                    villageBuild.setLng(village.getLng());
                    villageBuild.setDistrictId(village.getDistrictId());
                    villageBuild.setDistrictTxt(village.getDistrictTxt());

                    //创建部门信息
//                    DeptRespDTO deptResp = new DeptRespDTO();
//                    deptResp.setName( buildItem.getName() );
//                    deptResp.setParentId( dept.getData() );
//                    deptResp.setStatus( 0 );
//                    CommonResult<Long> depts = depApi.createDept( deptResp );
//                    if(depts.isError()){
//                        throw new ServiceException(501, "楼栋部门创建失败");
//                    }
//                    villageBuild.setOrgId(depts.getData());
                    villageBuild.setBuildCode(UniqueIdGenerator.generateUUID32());
                    if (buildMapper.insert(villageBuild) > 0 && buildItem.getLayerList() != null) {
                        for (LayerList layerItem : buildItem.getLayerList()) {
                            LayerDO villageLayer = new LayerDO();
                            villageLayer.setVillageId(village.getId());
                            villageLayer.setZoneId(villageZone.getId());
                            villageLayer.setBuildId(villageBuild.getId());
                            villageLayer.setLayerNumber(Math.toIntExact(layerItem.getNumber()));
                            villageLayer.setLayerName(layerItem.getName());
                            villageLayer.setSort(layerItem.getSort());
                            villageLayer.setStatus(1);
                            villageLayer.setLayerCode(UniqueIdGenerator.generateUUID32());
                            if (layerMapper.insert(villageLayer) > 0 && layerItem.getRoomList() != null) {
                                for (RoomList roomItem : layerItem.getRoomList()) {
                                    RoomDO villageRoom = new RoomDO();
                                    villageRoom.setVillageId(village.getId());
                                    villageRoom.setZoneId(villageZone.getId());
                                    villageRoom.setBuildId(villageBuild.getId());
                                    villageRoom.setLayerId(villageLayer.getId());
                                    villageRoom.setRoomNumber(roomItem.getNumber());
                                    villageRoom.setRoomName(roomItem.getName());
                                    villageRoom.setSort(roomItem.getSort());
                                    villageRoom.setInvitationStatus(0);
                                    villageRoom.setStatus(1);
                                    villageRoom.setRoomCode(UniqueIdGenerator.generateUUID32());
                                    roomMapper.insert(villageRoom);
                                }
                            }
                        }
                    }
                }
            }

            return "项目创建成功";
        } catch (Exception e) {
            e.printStackTrace();
            throw new ServiceException(501, "数据处理出错: " + e.getMessage());
        }
    }

    /**
     * @param reqVO
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public BuildArrRespVO getVillageAndBuild(BuildArrReqVO reqVO) {
        BuildArrRespVO buildArrRespVO = new BuildArrRespVO();
        List<Long> villageIdArr = reqVO.getVillageIdArr();
        List<Long> buildArr = reqVO.getBuildArr();

        // 项目列表
        List<VillageDO> villageList = new ArrayList<>();
        if (CollUtil.isEmpty(villageIdArr) && CollUtil.isEmpty(buildArr)) {
            return buildArrRespVO;
        }

        for (Long aLong : villageIdArr) {
            VillageDO villageDO = villageMapper.selectById(aLong);
            villageList.add(villageDO);
        }

        villageList.sort(Comparator.comparing(VillageDO::getSort).thenComparing(VillageDO::getId).reversed());

        // 楼宇列表
        List<BuildDO> villageBuildList = new ArrayList<>();
        if (CollUtil.isNotEmpty(villageIdArr)) {
            if (villageIdArr.size() == 1) {
                villageBuildList = buildMapper.selectList(new LambdaQueryWrapper<BuildDO>().eq(BuildDO::getVillageId, villageIdArr.get(0)));
            } else {
                villageBuildList = buildMapper.selectList(new LambdaQueryWrapper<BuildDO>().in(BuildDO::getVillageId, villageIdArr));
            }
        }

        if (CollUtil.isNotEmpty(buildArr)) {
            villageBuildList.addAll(buildMapper.selectBatchIds(buildArr));
        }

        villageBuildList = villageBuildList.stream()
                .filter(build -> build.getStatus().equals(1))
                .sorted(Comparator.comparing(BuildDO::getSort).thenComparing(BuildDO::getBuildNumber))
                .collect(Collectors.toList());

        // 不合并数组
        if (!reqVO.isMergeData()) {
            if (CollUtil.isNotEmpty(villageBuildList)) {
                villageIdArr = villageBuildList.stream()
                        .map(BuildDO::getVillageId)
                        .distinct()
                        .collect(Collectors.toList());

                if (villageIdArr.size() == 1) {
                    villageList = List.of(villageMapper.selectById(villageIdArr.get(0)));
                } else {
                    villageList = villageMapper.selectBatchIds(villageIdArr);
                }

                villageList.sort(Comparator.comparing(VillageDO::getSort).thenComparing(VillageDO::getId).reversed());
            }

            buildArrRespVO.setVillageList(BeanUtils.toBean(villageList, VillageRespVO.class));
            buildArrRespVO.setVillageBuildList(BeanUtils.toBean(villageBuildList, BuildRespVO.class));
            return buildArrRespVO;
        }

        // 将楼宇拼接成项目ID为下标的集合中
        List<BuildRespVO> buildRespVOS = BeanUtils.toBean(villageBuildList, BuildRespVO.class);
        Map<Long, List<BuildRespVO>> villageBuildTmpList = buildRespVOS.stream()
                .collect(Collectors.groupingBy(BuildRespVO::getVillageId));

        // 将楼宇拼接到项目中
        List<VillageRespVO> villageRespVOS = BeanUtils.toBean(villageList, VillageRespVO.class);
        for (VillageRespVO village : villageRespVOS) {
            village.setBuildList(villageBuildTmpList.getOrDefault(village.getId(), Collections.emptyList()));
        }

        return buildArrRespVO.setVillageRespVOS(villageRespVOS);
    }

    /**
     * 方法功能描述
     *
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public List<VillageDO> getAllVillageAndBuild() {

        return villageMapper.selectAllVillage();
    }

    /**
     * @param parkName
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public Long getParkNameId(String parkName) {
        LambdaQueryWrapper<VillageDO> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(VillageDO::getName, parkName);
        List<VillageDO> villageDOS = villageMapper.selectList(queryWrapper);
        if (CollUtil.isNotEmpty(villageDOS)) {
            return villageDOS.get(0).getId();
        }
        return null;
    }

    /**
     * @param villageReqVO
     * @param code
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public BuildArrRespVO villageAndBuildList(VillageReqVO villageReqVO, int code) {
        BuildArrRespVO respVO = new BuildArrRespVO();
        LambdaQueryWrapperX<VillageDO> wrapperX = new LambdaQueryWrapperX<>();
        // 查询失败统一使用 407 提示码（原 405 为“我的项目”场景）
        if (code == 405) {
            code = 407;
        }
        wrapperX.likeIfPresent(VillageDO::getName, villageReqVO.getName());
        wrapperX.orderByDesc(VillageDO::getSort);
        List<VillageDO> dos = villageMapper.selectList(wrapperX);
        if (CollUtil.isEmpty(dos)) {

            throw new ServiceException(code, "暂无项目数据，请先创建项目");
        }


        // 批量查询所有楼宇数据
        List<Long> villageIds = dos.stream()
                .map(VillageDO::getId)
                .filter(Objects::nonNull)
                .collect(Collectors.toList());

        Map<Long, List<BuildDO>> villageBuildMap = new HashMap<>();
        if (CollUtil.isNotEmpty(villageIds)) {
            LambdaQueryWrapperX<BuildDO> queryWrapper = new LambdaQueryWrapperX<BuildDO>();
            queryWrapper.in(BuildDO::getVillageId, villageIds);
            queryWrapper.likeIfPresent(BuildDO::getBuildName, villageReqVO.getBuildName());
            queryWrapper.orderByDesc(BuildDO::getSort);
            List<BuildDO> allBuilds = buildMapper.selectList(queryWrapper);
            // 按 villageId 分组
            villageBuildMap = allBuilds.stream()
                    .collect(Collectors.groupingBy(BuildDO::getVillageId));
        }

        List<VillageRespVO> villageList = new ArrayList<>();
        List<BuildRespVO> villageBuildList = new ArrayList<>();
        List<VillageRespVO> villageRespVOS = new ArrayList<>();

        for (VillageDO villageDO : dos) {
            if (villageDO.getId() == null) {
                continue;
            }
            VillageRespVO villageRespVO = BeanUtils.toBean(villageDO, VillageRespVO.class);
            villageList.add(villageRespVO);

            // 从 map 中获取楼宇列表
            List<BuildDO> buildDOS = villageBuildMap.get(villageDO.getId());
            if (CollUtil.isNotEmpty(buildDOS)) {
                List<BuildRespVO> buildRespVOS = BeanUtils.toBean(buildDOS, BuildRespVO.class);
                villageRespVO.setBuildList(buildRespVOS);
                villageBuildList.addAll(buildRespVOS);
            }
            villageRespVOS.add(villageRespVO);
        }


//        for (VillageDO villageDO : dos) {
//            if (villageDO.getId() == null) {
//                continue;
//            }
//            VillageRespVO villageRespVO = BeanUtils.toBean(villageDO, VillageRespVO.class);
//            villageList.add(villageRespVO);
//            List<BuildDO> buildDOS = buildMapper.selectList(new LambdaQueryWrapper<BuildDO>().eq(BuildDO::getVillageId, villageDO.getId()));
//            if (CollUtil.isNotEmpty(buildDOS)) {
//                List<BuildRespVO> buildRespVOS = BeanUtils.toBean(buildDOS, BuildRespVO.class);
//                villageRespVO.setBuildList(buildRespVOS);
//                villageBuildList.addAll(buildRespVOS);
//            }
//            villageRespVOS.add(villageRespVO);
//        }


        respVO.setVillageList(villageList);
        respVO.setVillageBuildList(villageBuildList);
        respVO.setVillageRespVOS(villageRespVOS);

        //查询建筑集合
        LambdaQueryWrapperX<VillageCollectionDO> queryWrapperX = new LambdaQueryWrapperX<>();
        queryWrapperX.eq(VillageCollectionDO::getUid, SecurityFrameworkUtils.getLoginUserId());
        List<VillageCollectionDO> collectionDOS = villageCollectionMapper.selectList(queryWrapperX);
        respVO.setVillageCollectionRespVOS(BeanUtils.toBean(collectionDOS, VillageCollectionRespVO.class));
        /*查询用户选择的设置---保留代码后期如果做数据权限可以进行修改
        LambdaQueryWrapperX<SpercialSettingDO> queryWrapperX = new LambdaQueryWrapperX<SpercialSettingDO>();
        queryWrapperX.eq( SpercialSettingDO::getUid, SecurityFrameworkUtils.getLoginUserId() )
                        .eq( SpercialSettingDO::getType, UserSettingConstants.USER_BUILD_SET )
                                .eq( SpercialSettingDO::getOrgId, TenantContextHolder.getTenantId() );
        SpercialSettingDO spercialSettingDO = spercialSettingMapper.selectOne( queryWrapperX );
        if(spercialSettingDO == null){
            throw new ServiceException(500, "获取用户配置保存信息失败，请选择楼宇后重试");
        }
        String content = spercialSettingDO.getContent();
        // 使用 Jackson ObjectMapper 解析 JSON 字符串为 Map
        ObjectMapper objectMapper = new ObjectMapper();
        Map<String, Object> dataMap = new HashMap<>();
        try {
            dataMap = objectMapper.readValue(content, new TypeReference<Map<String, Object>>() {});
        }catch (Exception e){
            e.printStackTrace();
            throw new ServiceException(500, "获取用户配置信息失败，请选择楼宇后重试");
        }


        // 创建 BuildArrReqVO 对象并设置数据
        BuildArrReqVO buildArrReqVO = new BuildArrReqVO();

        // 提取并设置 villageId 和 buildId
        List<Long> villageIdList = objectMapper.convertValue(dataMap.get("villageId"), new TypeReference<List<Long>>() {});
        List<Long> buildIdList = objectMapper.convertValue(dataMap.get("buildId"), new TypeReference<List<Long>>() {});
        buildArrReqVO.setVillageIdArr(villageIdList);
        buildArrReqVO.setBuildArr(buildIdList);
        buildArrReqVO.setMergeData(true);
        getVillageAndBuild( buildArrReqVO )
         */

        return respVO;
    }


    /**
     * 获取所有项目楼宇列表
     *
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public BuildArrRespVO villageAndBuildAllList() {
        VillageReqVO villageReqVO = new VillageReqVO();
        return villageAndBuildList(villageReqVO, 405);
    }

    /**
     * 获取楼宇树选择器数据
     *
     * @return 园区-楼宇树结构
     * @author YFPark
     */
    @Override
    public List<BuildTreeRespVO> getBuildTree() {
        // 1. 只查询 id、name 两个字段
        LambdaQueryWrapperX<VillageDO> villageWrapper = new LambdaQueryWrapperX<>();
        villageWrapper.select(VillageDO::getId, VillageDO::getName)
                .orderByDesc(VillageDO::getSort);
        List<VillageDO> villages = villageMapper.selectList(villageWrapper);
        if (CollUtil.isEmpty(villages)) {
            return Collections.emptyList();
        }

        // 2. 提取 villageId 集合，批量查询楼宇（只查 id、buildName、villageId）
        List<Long> villageIds = villages.stream()
                .map(VillageDO::getId)
                .filter(Objects::nonNull)
                .collect(Collectors.toList());

        Map<Long, List<BuildTreeItemVO>> villageBuildMap = new HashMap<>();
        if (CollUtil.isNotEmpty(villageIds)) {
            LambdaQueryWrapperX<BuildDO> buildWrapper = new LambdaQueryWrapperX<>();
            buildWrapper.select(BuildDO::getId, BuildDO::getBuildName, BuildDO::getVillageId)
                    .in(BuildDO::getVillageId, villageIds)
                    .orderByDesc(BuildDO::getSort);
            List<BuildDO> allBuilds = buildMapper.selectList(buildWrapper);

            villageBuildMap = allBuilds.stream()
                    .collect(Collectors.groupingBy(
                            BuildDO::getVillageId,
                            Collectors.mapping(b -> {
                                BuildTreeItemVO item = new BuildTreeItemVO();
                                item.setId(b.getId());
                                item.setBuildName(b.getBuildName());
                                item.setVillageId(b.getVillageId());
                                return item;
                            }, Collectors.toList())
                    ));
        }

        // 3. 内存组装
        List<BuildTreeRespVO> result = new ArrayList<>();
        for (VillageDO village : villages) {
            BuildTreeRespVO vo = new BuildTreeRespVO();
            vo.setId(village.getId());
            vo.setName(village.getName());
            vo.setBuildList(villageBuildMap.getOrDefault(village.getId(), Collections.emptyList()));
            result.add(vo);
        }
        return result;
    }

    /**
     * @param villageReqVO
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public CountDataVO projectManage(VillageReqVO villageReqVO) {
        CountDataVO countData = new CountDataVO();
        if (villageReqVO.getId() == null) {
            // 项目管理统计不限制当前登录人所属园区，未指定项目时查询全部数据
            villageReqVO.setVillageIds(null);
        } else {
            villageReqVO.setVillageIds(List.of(villageReqVO.getId()));
        }
        List<RoomRespVO> byVillageTypeRoomList = DataPermissionUtils.executeIgnore(() -> {

            return roomMapper.getRoomListByVillageIds(villageReqVO.getVillageIds());
        });
        if (byVillageTypeRoomList.isEmpty()) {
            return countData;
        }


        // 统计数据初始化
        countData.setManagementArea(BigDecimal.ZERO);
        countData.setRentableArea(BigDecimal.ZERO);
        countData.setRoomCount(0);
        countData.setRoomRentableCount(0L);
        countData.setRentableScale(BigDecimal.ZERO);
        countData.setMaxUseArea(BigDecimal.ZERO);
        countData.setUseLimitScale(BigDecimal.ZERO);
        countData.setMaxUseRoom(0);
        countData.setUseLimitRoomScale(BigDecimal.ZERO);

        BigDecimal totalManagementArea = BigDecimal.ZERO;
        BigDecimal totalRentableArea = BigDecimal.ZERO;
        int totalRoomCount = byVillageTypeRoomList.size();

        //可招商面积
        totalRentableArea = byVillageTypeRoomList.stream().filter(aa ->
                aa.getInvitationStatus() != null &&
                        aa.getInvitationStatus() == 1 &&
                        aa.getBuildArea() != null
        ).map(RoomRespVO::getBuildArea).reduce(BigDecimal.ZERO, BigDecimal::add);

        //管理面积
        totalManagementArea = byVillageTypeRoomList.stream().filter(aa ->
                aa.getRentalArea() != null
        ).map(RoomRespVO::getRentalArea).reduce(BigDecimal.ZERO, BigDecimal::add);

        countData.setManagementArea(formatNumber(totalManagementArea));
        countData.setRentableArea(formatNumber(totalRentableArea));
        countData.setRoomCount(totalRoomCount);

        //可招商房间数量
        Long totalRoomRentableCount = byVillageTypeRoomList.stream().filter(aa ->
                aa.getInvitationStatus() != null &&
                        aa.getInvitationStatus() == 1
        ).count();

        countData.setRoomRentableCount(totalRoomRentableCount);

        //可招商比例
        BigDecimal totalRentableScale = totalManagementArea.compareTo(BigDecimal.ZERO) > 0
                ? totalRentableArea.divide(totalManagementArea, 2, BigDecimal.ROUND_HALF_UP).multiply(new BigDecimal(100))
                : BigDecimal.ZERO;

        countData.setRentableScale(formatNumber(totalRentableScale));
        return countData;
    }

    /**
     * @param number
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    private BigDecimal formatNumber(BigDecimal number) {
        return number.setScale(2, BigDecimal.ROUND_HALF_UP);
    }

    /**
     * @param id
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public ProjectOverviewVO projectOverview(Long id) {
        ProjectOverviewVO projectOverviewVO = new ProjectOverviewVO();
        //查询项目
        VillageDO villageDO = villageMapper.selectOne(new LambdaQueryWrapperX<VillageDO>().eq(VillageDO::getId, id));
        if (villageDO == null) {
            return projectOverviewVO;
        }

        //计算实时均价
        // 说明：OpenPark 未迁移合同 V2（ContractV2Service），均价暂置 0
        BigDecimal averagePrice = BigDecimal.ZERO;
        projectOverviewVO.setAveragePrice(new BigDecimal(Tools.DecimalFormat(averagePrice.doubleValue() / 30)));

        //查询房间
        List<RoomDO> roomDOS = roomMapper.selectList(new LambdaQueryWrapperX<RoomDO>().eq(RoomDO::getVillageId, villageDO.getId()));
        if (CollUtil.isNotEmpty(roomDOS)) {

            //在租房间数
            int rentInRoom = roomDOS.stream().filter(roomDO -> roomDO.getRoomStatus() == 30).toList().size();
            projectOverviewVO.setRentInRoom(rentInRoom);

            //房源数量
            projectOverviewVO.setHousesNum(roomDOS.size());


            //房源合同数：OpenPark 未迁移合同（V1/V2），合同数暂置 0
            AtomicReference<Integer> contractCount = new AtomicReference<>(0);

            //管理面积
            BigDecimal managementArea = BigDecimal.ZERO;

            //建筑面积
//            BigDecimal builtArea = BigDecimal.ZERO;
            //在租面积
            BigDecimal rentedArea = BigDecimal.ZERO;
            //出租率
            BigDecimal rentalRate = BigDecimal.ZERO;
            //待租面积
            BigDecimal WaitingArea = BigDecimal.ZERO;


            for (RoomDO roomDO : roomDOS) {

                //建筑面积
//                builtArea = builtArea.add(roomDO.getBuildArea() == null ? BigDecimal.ZERO : roomDO.getBuildArea());
                //管理面积=计租面积
                managementArea = managementArea.add(roomDO.getRentalArea() == null ? BigDecimal.ZERO : roomDO.getRentalArea());
                rentedArea = rentedArea.add(roomDO.getRentalAreaIn() == null ? BigDecimal.ZERO : roomDO.getRentalAreaIn());
                //待租面积 = 计租面积 - 在租面积
                WaitingArea = WaitingArea.add((roomDO.getRentalArea() == null ? BigDecimal.ZERO : roomDO.getRentalArea()).subtract(roomDO.getRentalAreaIn() == null ? BigDecimal.ZERO : roomDO.getRentalAreaIn()));

            }


            projectOverviewVO.setContractCount(contractCount.get());
            projectOverviewVO.setManagementArea(managementArea);
//            projectOverviewVO.setBuiltArea(builtArea);
            projectOverviewVO.setWaitingArea(WaitingArea);
            projectOverviewVO.setRentedArea(rentedArea);

            rentalRate = rentedArea.compareTo(BigDecimal.ZERO) > 0
                    ? rentedArea.divide(managementArea, 2, BigDecimal.ROUND_HALF_UP).multiply(new BigDecimal(100))
                    : BigDecimal.ZERO;
            projectOverviewVO.setRentalRate(rentalRate);

        }
        //建筑面积统计楼宇的建筑面积之和
        List<BuildDO> buildDOS = buildMapper.selectList(new LambdaQueryWrapperX<BuildDO>().eq(BuildDO::getVillageId, villageDO.getId()));
        if (CollUtil.isNotEmpty(buildDOS)) {
            BigDecimal builtArea = BigDecimal.ZERO;
            for (BuildDO buildDO : buildDOS) {
                builtArea = builtArea.add(buildDO.getBuildArea() == null ? BigDecimal.ZERO : buildDO.getBuildArea());
            }
            projectOverviewVO.setBuiltArea(builtArea);
        }

        return projectOverviewVO;
    }


    /**
     * 项目概况统计（V2 合同）
     * <p>
     * 与 {@link #projectOverview(Long)} 口径一致，差异点：
     * <ul>
     *   <li>实时均价：OpenPark 未迁移合同 V2，均价暂置 0</li>
     *   <li>在租合同数：OpenPark 未迁移合同 V2，合同数暂置 0</li>
     *   <li>房间/面积/建筑面积均来自共享的 village_room / village_build，逻辑与 V1 一致</li>
     * </ul>
     *
     * @param id 项目id
     * @return 项目概况统计
     */
    @Override
    public ProjectOverviewVO projectOverviewForV2(Long id) {
        ProjectOverviewVO projectOverviewVO = new ProjectOverviewVO();
        //查询项目
        VillageDO villageDO = villageMapper.selectOne(new LambdaQueryWrapperX<VillageDO>().eq(VillageDO::getId, id));
        if (villageDO == null) {
            return projectOverviewVO;
        }

        //计算实时均价（说明：OpenPark 未迁移合同 V2，均价暂置 0）
        BigDecimal averagePrice = BigDecimal.ZERO;
        projectOverviewVO.setAveragePrice(new BigDecimal(Tools.DecimalFormat(averagePrice.doubleValue() / 30)));

        //查询房间
        List<RoomDO> roomDOS = roomMapper.selectList(new LambdaQueryWrapperX<RoomDO>().eq(RoomDO::getVillageId, villageDO.getId()));
        if (CollUtil.isNotEmpty(roomDOS)) {

            //在租房间数
            int rentInRoom = roomDOS.stream().filter(roomDO -> roomDO.getRoomStatus() == 30).toList().size();
            projectOverviewVO.setRentInRoom(rentInRoom);

            //房源数量
            projectOverviewVO.setHousesNum(roomDOS.size());

            //房源合同数：OpenPark 未迁移合同 V2（ContractV2QueryService），合同数暂置 0
            projectOverviewVO.setContractCount(0);

            //管理面积
            BigDecimal managementArea = BigDecimal.ZERO;

            //在租面积
            BigDecimal rentedArea = BigDecimal.ZERO;
            //出租率
            BigDecimal rentalRate = BigDecimal.ZERO;
            //待租面积
            BigDecimal WaitingArea = BigDecimal.ZERO;

            for (RoomDO roomDO : roomDOS) {
                //管理面积=计租面积
                BigDecimal rentalArea = roomDO.getRentalArea() == null ? BigDecimal.ZERO : roomDO.getRentalArea();
                managementArea = managementArea.add(rentalArea);
                //在租面积：按房间状态（30=在租）统计计租面积，
                //与楼宇口径 projectBuildForV2 保持一致；rentalAreaIn 字段不会随合同起租/退租自动维护，直接使用会导致项目级出租率为0
                if (roomDO.getRoomStatus() != null && roomDO.getRoomStatus() == 30) {
                    rentedArea = rentedArea.add(rentalArea);
                }
            }
            //待租面积 = 管理面积 - 在租面积
            WaitingArea = managementArea.subtract(rentedArea);

            projectOverviewVO.setManagementArea(managementArea);
            projectOverviewVO.setWaitingArea(WaitingArea);
            projectOverviewVO.setRentedArea(rentedArea);

            //出租率 = 在租面积 / 管理面积 × 100（先乘100再除，避免中间精度丢失）
            rentalRate = managementArea.compareTo(BigDecimal.ZERO) > 0
                    ? rentedArea.multiply(new BigDecimal(100)).divide(managementArea, 2, BigDecimal.ROUND_HALF_UP)
                    : BigDecimal.ZERO;
            projectOverviewVO.setRentalRate(rentalRate);
        }
        //建筑面积统计楼宇的建筑面积之和
        List<BuildDO> buildDOS = buildMapper.selectList(new LambdaQueryWrapperX<BuildDO>().eq(BuildDO::getVillageId, villageDO.getId()));
        if (CollUtil.isNotEmpty(buildDOS)) {
            BigDecimal builtArea = BigDecimal.ZERO;
            for (BuildDO buildDO : buildDOS) {
                builtArea = builtArea.add(buildDO.getBuildArea() == null ? BigDecimal.ZERO : buildDO.getBuildArea());
            }
            projectOverviewVO.setBuiltArea(builtArea);
        }

        return projectOverviewVO;
    }


    /**
     * 刷新项目周边交通信息与街道编码
     * <p>
     * 说明：OpenPark 未迁移地图服务（MapApi），此处保留方法签名，地图信息暂不刷新，
     * 项目经纬度按传入值保存。
     */
    private void refreshMapInfo(VillageDO village) {
        // 地图信息暂不刷新
    }

    /**
     * @param ids
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public Map<Long, String> selectVillageNameByIds(List<Long> ids) {
        if (ObjectUtil.isEmpty(ids)) {
            return new HashMap<>();
        }
        List<VillageDO> villageDOS = villageMapper.selectBatchIds(ids);
        if (ObjectUtil.isNull(villageDOS)) {
            return new HashMap<>();
        }
        return villageDOS.stream().collect(Collectors.toMap(VillageDO::getId, VillageDO::getName));
    }

    /**
     * @param ids
     * @return
     */
    @Override
    public List<VillageReqVO> selectVillageByIdList(List<Long> ids) {
        List<VillageDO> villageDOList = Lists.newArrayList();
        if (CollUtil.isNotEmpty(ids)) {
            villageDOList = villageMapper.selectByIds(ids);
        } else {
            //当前登录用户所在部门没有授权项目时查询所有项目，但是由于个别项目的园区数量太多，
            //查询全部会很慢，默认查询100个园区项目
            LambdaQueryWrapperX<VillageDO> queryWrapperX = new LambdaQueryWrapperX<>();
            queryWrapperX.last("limit 100");
            villageDOList = villageMapper.selectList(queryWrapperX);
        }

        return BeanUtils.toBean(villageDOList, VillageReqVO.class);
    }

    /**
     * @param ids
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    @DataPermission(enable = false)
    public Map<Long, String> selectNotIsolationVillageNameByIds(List<Long> ids) {
        return selectVillageNameByIds(ids);
    }

    /**
     * @param names
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public Map<String, Long> getVillageIdMapByName(List<String> names) {
        if (ObjectUtil.isEmpty(names)) {
            return new HashMap<>();
        }
        LambdaQueryWrapperX<VillageDO> queryWrapperX = new LambdaQueryWrapperX<>();
        queryWrapperX.in(VillageDO::getName, names);
        List<VillageDO> villageDOS = villageMapper.selectList(queryWrapperX);
        if (ObjectUtil.isNull(villageDOS)) {
            return new HashMap<>();
        }
        return villageDOS.stream().collect(Collectors.toMap(VillageDO::getName, VillageDO::getId));
    }

    /**
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public List<VillageDO> villageListNoQuarantine() {
        return villageMapper.selectList();
    }

    /**
     * 获取我的项目楼宇列表
     *
     * @return cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.villagebuild.BuildArrRespVO
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public BuildArrRespVO getMyVillageAndBuildListExDate(VillageReqVO villageReqVO) {

        // 说明：OpenPark 未迁移楼栋授权信息，buildIds 为空时直接返回全部项目及其楼宇
        Set<Long> buildIds = new HashSet<>();
        if (ObjectUtil.isEmpty(buildIds)) {
            return villageAndBuildList(villageReqVO, 405);
        }
        LambdaQueryWrapperX<BuildDO>queryWrapperX=new LambdaQueryWrapperX<>();
        queryWrapperX.in(BuildDO::getId, buildIds);
        queryWrapperX.orderByDesc(BuildDO::getSort);
        List<BuildDO> buildDOS = buildMapper.selectList(queryWrapperX);
        Set<Long> villageSet = buildDOS.stream().map(BuildDO::getVillageId).filter(Objects::nonNull).collect(Collectors.toSet());
        BuildArrRespVO respVO = new BuildArrRespVO();
        LambdaQueryWrapperX<VillageDO> wrapperX = new LambdaQueryWrapperX<>();
        if (villageMapper.selectCount(wrapperX) == 0) {
            throw new ServiceException(501, "暂无项目数据，请先创建项目");
        }
        wrapperX.in(VillageDO::getId, villageSet);
        wrapperX.likeIfPresent(VillageDO::getName, villageReqVO.getName());
        wrapperX.orderByDesc(VillageDO::getSort);
        List<VillageDO> villageDOS = villageMapper.selectList(wrapperX);
        Map<Long, List<BuildDO>> buildMap = buildDOS.stream().collect(Collectors.groupingBy(BuildDO::getVillageId));

        List<VillageRespVO> villageList = new ArrayList<>();
        List<BuildRespVO> villageBuildList = new ArrayList<>();
        List<VillageRespVO> villageRespVOS = new ArrayList<>();
        for (VillageDO villageDO : villageDOS) {
            if (villageDO.getId() == null) {
                continue;
            }
            VillageRespVO villageRespVO = BeanUtils.toBean(villageDO, VillageRespVO.class);
            villageList.add(villageRespVO);
            List<BuildDO> villageBuilds = buildMap.get(villageDO.getId());
            if (CollUtil.isNotEmpty(villageBuilds)) {
                List<BuildRespVO> buildRespVOS = BeanUtils.toBean(villageBuilds, BuildRespVO.class);
                villageRespVO.setBuildList(buildRespVOS);
                villageBuildList.addAll(buildRespVOS);
            }
            villageRespVOS.add(villageRespVO);
        }
        respVO.setVillageList(villageList);
        respVO.setVillageBuildList(villageBuildList);
        respVO.setVillageRespVOS(villageRespVOS);

        //查询建筑集合
        LambdaQueryWrapperX<VillageCollectionDO> queryWrapperX1 = new LambdaQueryWrapperX<>();
        queryWrapperX1.eq(VillageCollectionDO::getUid, SecurityFrameworkUtils.getLoginUserId());
        List<VillageCollectionDO> collectionDOS = villageCollectionMapper.selectList(queryWrapperX1);
        respVO.setVillageCollectionRespVOS(BeanUtils.toBean(collectionDOS, VillageCollectionRespVO.class));


        return respVO;

    }

    /**
     * 获取全部建筑树 园区->建筑
     */
    @Override
    public List<AllVillageTypeVO> getAllBuildTree() {

        // 楼宇
        List<BuildDO> buildDOS = buildMapper.selectList(
                new LambdaQueryWrapperX<BuildDO>().select(BuildDO::getVillageId, BuildDO::getId, BuildDO::getBuildName));
        Map<Long, List<BuildDO>> buildMap = buildDOS.stream().collect(Collectors.groupingBy(BuildDO::getVillageId));

        // 园区（已移除项目类型，全部园区归入同一分组）
        List<VillageDO> villageDOS = villageMapper.selectList(
                new LambdaQueryWrapperX<VillageDO>().select(VillageDO::getId, VillageDO::getName));

        List<AllVillageTypeVO.AllVillageVO> allVillageVOS = new ArrayList<>();
        for (VillageDO villageDO : villageDOS) {
            List<AllVillageTypeVO.AllBuildVO> allBuildVOS = new ArrayList<>();
            for (BuildDO buildDO : buildMap.getOrDefault(villageDO.getId(), new ArrayList<>())) {
                AllVillageTypeVO.AllBuildVO allBuildVO = new AllVillageTypeVO.AllBuildVO();
                allBuildVO.setId(buildDO.getId())
                        .setBuildName(buildDO.getBuildName());
                allBuildVOS.add(allBuildVO);
            }
            AllVillageTypeVO.AllVillageVO allVillageVO = new AllVillageTypeVO.AllVillageVO();
            allVillageVO.setId(villageDO.getId())
                    .setVillageName(villageDO.getName())
                    .setAllBuildVOS(allBuildVOS);
            allVillageVOS.add(allVillageVO);
        }
        // 统一返回一个“全部”分组
        AllVillageTypeVO allVillageTypeVO = new AllVillageTypeVO();
        allVillageTypeVO.setId(0L)
                .setTypeName("全部")
                .setVillageDOS(allVillageVOS);
        List<AllVillageTypeVO> result = new ArrayList<>();
        result.add(allVillageTypeVO);
        return result;
    }

    @Override
    @DataPermission(enable = false)
    public Map<String, Long> getVillageIdsByNames(Set<String> villageNameSet) {
        if (ObjectUtil.isEmpty(villageNameSet)) {
            return new HashMap<>();
        }
        LambdaQueryWrapperX<VillageDO> lambdaQueryWrapperX = new LambdaQueryWrapperX<>();
        lambdaQueryWrapperX.in(VillageDO::getName, villageNameSet)
                .select(VillageDO::getId, VillageDO::getName);
        List<VillageDO> villageDOS = villageMapper.selectList(lambdaQueryWrapperX);
        return villageDOS.stream().collect(Collectors.toMap(VillageDO::getName, VillageDO::getId));
    }
}
