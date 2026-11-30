/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.mysql.village;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.mybatis.core.mapper.BaseMapperX;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.overview.vo.PieChartVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.RoomPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.RoomRespVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.dataLargeScreen.rentControlManagement.VacancyDayRoomDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.BuildRoomCountDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.DistributionOfResourceHouseTypesDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.RoomDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.RoomVacancyDaysDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.VillageRoomStatsDO;
import com.alibaba.fastjson.JSONObject;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.math.BigDecimal;
import java.util.Collection;
import java.util.List;

/**
 * 项目房间 Mapper
 */
@Mapper
public interface RoomMapper extends BaseMapperX<RoomDO> {

    /**
     * @param roomIds
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    List<JSONObject> getByIdsVillageList(@Param("roomIds") List<String> roomIds);

    /**
     * 获取前多少名的空置房间信息
     *
     * @param top
     * @param buildIds
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    List<VacancyDayRoomDO> getVacancyDayTopFive(@Param("top") Integer top, @Param("buildIds") List<Long> buildIds);

    /**
     * @param reqVO
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    default PageResult<RoomDO> selectPage(RoomPageReqVO reqVO) {
        return selectPage(reqVO, new LambdaQueryWrapperX<RoomDO>()
                .eqIfPresent(RoomDO::getRoomNumber, reqVO.getRoomNumber())
                .likeIfPresent(RoomDO::getRoomName, reqVO.getRoomName())
                .eqIfPresent(RoomDO::getRoomAliasId, reqVO.getRoomAliasId())
                .eqIfPresent(RoomDO::getParentRoomId, reqVO.getParentRoomId())
                .eqIfPresent(RoomDO::getSubRoomCount, reqVO.getSubRoomCount())
                .eqIfPresent(RoomDO::getSubRoomRentCount, reqVO.getSubRoomRentCount())
                .eqIfPresent(RoomDO::getBuildArea, reqVO.getBuildArea())
                .eqIfPresent(RoomDO::getInsideArea, reqVO.getInsideArea())
                .eqIfPresent(RoomDO::getRentalArea, reqVO.getRentalArea())
                .eqIfPresent(RoomDO::getRentalAreaIn, reqVO.getRentalAreaIn())
                .eqIfPresent(RoomDO::getChargingArea, reqVO.getChargingArea())
                .eqIfPresent(RoomDO::getChargingAreaIn, reqVO.getChargingAreaIn())
                .eqIfPresent(RoomDO::getLeaseStart, reqVO.getLeaseStart())
                .eqIfPresent(RoomDO::getLeaseEnd, reqVO.getLeaseEnd())
                .betweenIfPresent(RoomDO::getDeliverTime, reqVO.getDeliverTime())
                .eqIfPresent(RoomDO::getInvitationStatus, reqVO.getInvitationStatus())
                .eqIfPresent(RoomDO::getInvestmentPolicy, reqVO.getInvestmentPolicy())
                .eqIfPresent(RoomDO::getInvestmentConditions, reqVO.getInvestmentConditions())
                .eqIfPresent(RoomDO::getImages, reqVO.getImages())
                .eqIfPresent(RoomDO::getPriceUnit, reqVO.getPriceUnit())
                .eqIfPresent(RoomDO::getPriceUnitMin, reqVO.getPriceUnitMin())
                .eqIfPresent(RoomDO::getPreUnitPrice, reqVO.getPreUnitPrice())
                .eqIfPresent(RoomDO::getPreUnitPriceMin, reqVO.getPreUnitPriceMin())
                .eqIfPresent(RoomDO::getTagIdArr, reqVO.getTagIdArr())
                .eqIfPresent(RoomDO::getContractInfo, reqVO.getContractInfo())
                .eqIfPresent(RoomDO::getContractCount, reqVO.getContractCount())
                .eqIfPresent(RoomDO::getDecoration, reqVO.getDecoration())
                .eqIfPresent(RoomDO::getPropertyRight, reqVO.getPropertyRight())
                .eqIfPresent(RoomDO::getFloorHeight, reqVO.getFloorHeight())
                .eqIfPresent(RoomDO::getLoadMax, reqVO.getLoadMax())
                // 楼层/楼栋传 -1 表示不限（查询全部）
                .eq(reqVO.getLayerId() != null && reqVO.getLayerId() != -1,
                        RoomDO::getLayerId, reqVO.getLayerId())
                .eqIfPresent(RoomDO::getUnitId, reqVO.getUnitId())
                .eq(reqVO.getBuildId() != null && reqVO.getBuildId() != -1,
                        RoomDO::getBuildId, reqVO.getBuildId())
                .eqIfPresent(RoomDO::getZoneId, reqVO.getZoneId())
                .eqIfPresent(RoomDO::getVillageId, reqVO.getVillageId())
                .eqIfPresent(RoomDO::getSort, reqVO.getSort())
                .eqIfPresent(RoomDO::getStatus, reqVO.getStatus())
                .eqIfPresent(RoomDO::getThreeDimensionalId, reqVO.getThreeDimensionalId())
                .eqIfPresent(RoomDO::getRoomStatus, reqVO.getRoomStatus())
                .eqIfPresent(RoomDO::getHouseType, reqVO.getHouseType())
                .eqIfPresent(RoomDO::getRecordNo, reqVO.getRecordNo())
                .eqIfPresent(RoomDO::getPromoterMoney, reqVO.getPromoterMoney())
                .eqIfPresent(RoomDO::getPromoterMoneyUnit, reqVO.getPromoterMoneyUnit())
                .eqIfPresent(RoomDO::getExtraConfig, reqVO.getExtraConfig())
                .eqIfPresent(RoomDO::getVrLink, reqVO.getVrLink())
                .eqIfPresent(RoomDO::getVideo, reqVO.getVideo())
                .eqIfPresent(RoomDO::getVrVideoSort, reqVO.getVrVideoSort())
                .eqIfPresent(RoomDO::getMonthHits, reqVO.getMonthHits())
                .eqIfPresent(RoomDO::getSplitParentArea, reqVO.getSplitParentArea())
                .eqIfPresent(RoomDO::getIsLock, reqVO.getIsLock())
                .eqIfPresent(RoomDO::getIsUnreal, reqVO.getIsUnreal())
                .eqIfPresent(RoomDO::getExtraLock, reqVO.getExtraLock())
                .betweenIfPresent(RoomDO::getCreateTime, reqVO.getCreateTime())
                .orderByDesc(RoomDO::getSort));
    }

    /**
     * 统计空置天数
     *
     * @param buildIds
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    List<RoomVacancyDaysDO> getVacancyDays(@Param("buildIds") List<Long> buildIds);

    /**
     * 面积统计
     *
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    List<DistributionOfResourceHouseTypesDO> distributionOfResourceHouseTypes();


    /**
     * 累计空置排名
     *
     * @param buildIds 楼宇ids
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    List<PieChartVO> accumulatedVacantAreaRanking(@Param("buildIds") List<Long> buildIds);

    /**
     * 房源标签统计
     *
     * @param buildIds
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    List<PieChartVO> propertyLabelAnalysis(@Param("buildIds") List<Long> buildIds);

    /**
     * 流转率排名
     *
     * @param buildIds 楼宇ids
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    List<PieChartVO> rankingOfCirculationEfficiency(@Param("buildIds") List<Long> buildIds);

    /**
     * 空置天数分析
     *
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    List<PieChartVO> analysisOfVacancyDays();

    /**
     * 装修分布分析
     *
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    List<PieChartVO> roomDecorationDistributionAnalysis();

    /**
     * 房间面积统计
     *
     * @param roomStatus       房间状态 状态(10-空置状态，20-已预订，30-出租中)
     * @param invitationStatus 招商状态 1-招商，0-不招商（出租后默认设置不招商）
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    BigDecimal roomAreaStatistics(@Param("roomStatus") Integer roomStatus, @Param("invitationStatus") Integer invitationStatus);


    /**
     * 面积统计
     *
     * @param roomIds 房间ids
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    BigDecimal totalArea(@Param("roomIds") Collection<Long> roomIds);

    /**
     * @param roomIds
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    List<JSONObject> getByRoomIdInfoList(@Param("roomIds") String roomIds);

    /**
     * @param type
     * @param villageIds
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    List<RoomRespVO> getRoomListByVillageIds(@Param("villageIds") List<Long> villageIds);

    /**
     * @param page
     * @param pageReqVO
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    IPage<RoomRespVO> getResourceListPage(Page<?> page, @Param("param") RoomPageReqVO pageReqVO);

    /**
     * 批量按楼宇ID分组统计房间数（仅统计未删除的房间）
     *
     * @param buildIds 楼宇ID列表
     * @return 每个楼宇的房间统计结果
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    List<BuildRoomCountDO> countGroupByBuildIds(@Param("buildIds") List<Long> buildIds, @Param("isUnreal") String isUnreal);

    /**
     * 批量按项目分组统计房间面积与数量（仅统计未删除的房间）
     *
     * @param villageIds 项目编号列表
     * @return 每个项目的统计结果
     */
    List<VillageRoomStatsDO> selectStatsByVillageIds(@Param("villageIds") Collection<Long> villageIds);

    default RoomDO selectByRoomNumber(String roomNumber) {
        return selectOne(RoomDO::getRoomNumber, roomNumber);
    }

}