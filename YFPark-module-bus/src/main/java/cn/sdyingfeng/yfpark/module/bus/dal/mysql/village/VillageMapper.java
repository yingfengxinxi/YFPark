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
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.VillagePageReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.VillageDO;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

/**
 * 社区 Mapper
 */
@Mapper
public interface VillageMapper extends BaseMapperX<VillageDO> {

    /**
     * 
     * @param reqVO 
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    default PageResult<VillageDO> selectPage(VillagePageReqVO reqVO) {
        return selectPage(reqVO, new LambdaQueryWrapperX<VillageDO>()
                .likeIfPresent(VillageDO::getName, reqVO.getName())
                .likeIfPresent(VillageDO::getShortName, reqVO.getShortName())
                .eqIfPresent(VillageDO::getDescribe, reqVO.getDescribe())
                .eqIfPresent(VillageDO::getLogo, reqVO.getLogo())
                .eqIfPresent(VillageDO::getDistrictTxt, reqVO.getDistrictTxt())
                .eqIfPresent(VillageDO::getAddress, reqVO.getAddress())
                .eqIfPresent(VillageDO::getLng, reqVO.getLng())
                .eqIfPresent(VillageDO::getLat, reqVO.getLat())
                .eqIfPresent(VillageDO::getManagementArea, reqVO.getManagementArea())
                .eqIfPresent(VillageDO::getRentableArea, reqVO.getRentableArea())
                .eqIfPresent(VillageDO::getRoomRentableCount, reqVO.getRoomRentableCount())
                .eqIfPresent(VillageDO::getRoomCount, reqVO.getRoomCount())
                .eqIfPresent(VillageDO::getTagIdArr, reqVO.getTagIdArr())
                .eqIfPresent(VillageDO::getWechatNumber, reqVO.getWechatNumber())
                .eqIfPresent(VillageDO::getStatus, reqVO.getStatus())
                .eqIfPresent(VillageDO::getThreeDimensionalFile, reqVO.getThreeDimensionalFile())
                .eqIfPresent(VillageDO::getThreeDimensionalId, reqVO.getThreeDimensionalId())
                .eqIfPresent(VillageDO::getDimensionalBgImg, reqVO.getDimensionalBgImg())
                .eqIfPresent(VillageDO::getRoomStatusColor, reqVO.getRoomStatusColor())
                .eqIfPresent(VillageDO::getOrgId, reqVO.getOrgId())
                .eqIfPresent(VillageDO::getCountryId, reqVO.getCountryId())
                .eqIfPresent(VillageDO::getProvinceId, reqVO.getProvinceId())
                .eqIfPresent(VillageDO::getCityId, reqVO.getCityId())
                .eqIfPresent(VillageDO::getDistrictId, reqVO.getDistrictId())
                .eqIfPresent(VillageDO::getStreetId, reqVO.getStreetId())
                .eqIfPresent(VillageDO::getCommunityId, reqVO.getCommunityId())
                .eqIfPresent(VillageDO::getRoomMinPrice, reqVO.getRoomMinPrice())
                .eqIfPresent(VillageDO::getRoomAveragePrice, reqVO.getRoomAveragePrice())
                .eqIfPresent(VillageDO::getTrafficInfo, reqVO.getTrafficInfo())
                .eqIfPresent(VillageDO::getExtraConfig, reqVO.getExtraConfig())
                .eqIfPresent(VillageDO::getVrLink, reqVO.getVrLink())
                .eqIfPresent(VillageDO::getVideo, reqVO.getVideo())
                .eqIfPresent(VillageDO::getVrVideoSort, reqVO.getVrVideoSort())
                .eqIfPresent(VillageDO::getMonthHits, reqVO.getMonthHits())
                .eqIfPresent(VillageDO::getSort, reqVO.getSort())
                .eqIfPresent(VillageDO::getMicroServiceConfig, reqVO.getMicroServiceConfig())
                .betweenIfPresent(VillageDO::getCreateTime, reqVO.getCreateTime())
                .orderByDesc(VillageDO::getSort));
    }
    /**
     * 查询所有的village，不分type，也不分页
     *
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    public List<VillageDO> selectAllVillage();

}
