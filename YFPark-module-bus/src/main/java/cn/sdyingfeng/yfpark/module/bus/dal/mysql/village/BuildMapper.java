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
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.BuildPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.BuildReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.BuildRespVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.BuildDO;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

/**
 * 项目楼栋 Mapper
 */
@Mapper
public interface BuildMapper extends BaseMapperX<BuildDO> {

    /**
     * 
     * @param reqVO 
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    default PageResult<BuildDO> selectPage(BuildPageReqVO reqVO) {
        return selectPage(reqVO, new LambdaQueryWrapperX<BuildDO>()
                .eqIfPresent(BuildDO::getBuildNumber, reqVO.getBuildNumber())
                .likeIfPresent(BuildDO::getBuildName, reqVO.getBuildName())
                .eqIfPresent(BuildDO::getLogo, reqVO.getLogo())
                .eqIfPresent(BuildDO::getZoneId, reqVO.getZoneId())
                .eqIfPresent(BuildDO::getVillageId, reqVO.getVillageId())
                .inIfPresent(BuildDO::getVillageId, reqVO.getVillageIdList())
                .eqIfPresent(BuildDO::getHaveUnit, reqVO.getHaveUnit())
                .eqIfPresent(BuildDO::getDistrictTxt, reqVO.getDistrictTxt())
                .eqIfPresent(BuildDO::getCountryId, reqVO.getCountryId())
                .eqIfPresent(BuildDO::getProvinceId, reqVO.getProvinceId())
                .eqIfPresent(BuildDO::getCityId, reqVO.getCityId())
                .eqIfPresent(BuildDO::getDistrictId, reqVO.getDistrictId())
                .eqIfPresent(BuildDO::getStreetId, reqVO.getStreetId())
                .eqIfPresent(BuildDO::getCommunityId, reqVO.getCommunityId())
                .eqIfPresent(BuildDO::getLng, reqVO.getLng())
                .eqIfPresent(BuildDO::getLat, reqVO.getLat())
                .eqIfPresent(BuildDO::getAddress, reqVO.getAddress())
                .eqIfPresent(BuildDO::getFloorHeight, reqVO.getFloorHeight())
                .eqIfPresent(BuildDO::getPropertyRight, reqVO.getPropertyRight())
                .eqIfPresent(BuildDO::getBuildArea, reqVO.getBuildArea())
                .eqIfPresent(BuildDO::getPropertyArea, reqVO.getPropertyArea())
                .eqIfPresent(BuildDO::getRentableArea, reqVO.getRentableArea())
                .eqIfPresent(BuildDO::getSelfUseArea, reqVO.getSelfUseArea())
                .eqIfPresent(BuildDO::getSupportingArea, reqVO.getSupportingArea())
                .eqIfPresent(BuildDO::getPropertyNumber, reqVO.getPropertyNumber())
                .eqIfPresent(BuildDO::getLandNumber, reqVO.getLandNumber())
                .eqIfPresent(BuildDO::getEstateNumber, reqVO.getEstateNumber())
                .eqIfPresent(BuildDO::getParkingArea, reqVO.getParkingArea())
                .eqIfPresent(BuildDO::getParkingCount, reqVO.getParkingCount())
                .eqIfPresent(BuildDO::getManagementArea, reqVO.getManagementArea())
                .eqIfPresent(BuildDO::getRoomCount, reqVO.getRoomCount())
                .eqIfPresent(BuildDO::getRentInArea, reqVO.getRentInArea())
                .eqIfPresent(BuildDO::getRentInRoom, reqVO.getRentInRoom())
                .eqIfPresent(BuildDO::getRentInContract, reqVO.getRentInContract())
                .eqIfPresent(BuildDO::getInvitationRoomCount, reqVO.getInvitationRoomCount())
                .eqIfPresent(BuildDO::getRevenueTarget, reqVO.getRevenueTarget())
                .eqIfPresent(BuildDO::getAccountDefault, reqVO.getAccountDefault())
                .eqIfPresent(BuildDO::getExtraConfig, reqVO.getExtraConfig())
                .eqIfPresent(BuildDO::getTagInfo, reqVO.getTagInfo())
                .eqIfPresent(BuildDO::getIsHot, reqVO.getIsHot())
                .eqIfPresent(BuildDO::getSort, reqVO.getSort())
                .eqIfPresent(BuildDO::getStatus, reqVO.getStatus())
                .eqIfPresent(BuildDO::getThreeDimensionalFile, reqVO.getThreeDimensionalFile())
                .eqIfPresent(BuildDO::getThreeDimensionalId, reqVO.getThreeDimensionalId())
                .eqIfPresent(BuildDO::getDimensionalBgImg, reqVO.getDimensionalBgImg())
                .betweenIfPresent(BuildDO::getCreateTime, reqVO.getCreateTime())
                .orderByDesc(BuildDO::getSort));
    }


    /**
     * 
     * @param buildReqVO 
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    List<BuildRespVO> getByVillageTypeBuildList(BuildReqVO buildReqVO);
}
