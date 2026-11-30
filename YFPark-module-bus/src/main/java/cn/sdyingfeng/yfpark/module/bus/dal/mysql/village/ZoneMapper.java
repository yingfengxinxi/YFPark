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
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.ZonePageReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.ZoneDO;
import org.apache.ibatis.annotations.Mapper;

/**
 * 项目分区 Mapper
 */
@Mapper
public interface ZoneMapper extends BaseMapperX<ZoneDO> {

    /**
     * 
     * @param reqVO 
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    default PageResult<ZoneDO> selectPage(ZonePageReqVO reqVO) {
        return selectPage(reqVO, new LambdaQueryWrapperX<ZoneDO>()
                .eqIfPresent(ZoneDO::getZoneNumber, reqVO.getZoneNumber())
                .likeIfPresent(ZoneDO::getZoneName, reqVO.getZoneName())
                .eqIfPresent(ZoneDO::getVillageId, reqVO.getVillageId())
                .eqIfPresent(ZoneDO::getSort, reqVO.getSort())
                .eqIfPresent(ZoneDO::getStatus, reqVO.getStatus())
                .betweenIfPresent(ZoneDO::getCreateTime, reqVO.getCreateTime())
                .orderByDesc(ZoneDO::getCreateTime));
    }

}
