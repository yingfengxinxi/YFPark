/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.mysql.application;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.mybatis.core.mapper.BaseMapperX;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.application.vo.VisitorAppointmentPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.application.VisitorAppointmentDO;
import org.apache.ibatis.annotations.Mapper;

/**
 * 访客预约记录 Mapper
 */
@Mapper
public interface VisitorAppointmentMapper extends BaseMapperX<VisitorAppointmentDO> {

    /**
     * 分页查询访客预约记录
     */
    default PageResult<VisitorAppointmentDO> selectPage(VisitorAppointmentPageReqVO reqVO) {
        return selectPage(reqVO, new LambdaQueryWrapperX<VisitorAppointmentDO>()
                .likeIfPresent(VisitorAppointmentDO::getName, reqVO.getName())
                .likeIfPresent(VisitorAppointmentDO::getMobile, reqVO.getMobile())
                .likeIfPresent(VisitorAppointmentDO::getCompany, reqVO.getCompany())
                .eqIfPresent(VisitorAppointmentDO::getVillageIds, reqVO.getVillageIds())
                .eqIfPresent(VisitorAppointmentDO::getStatus, reqVO.getStatus())
                .betweenIfPresent(VisitorAppointmentDO::getCreateTime, reqVO.getCreateTime())
                .orderByDesc(VisitorAppointmentDO::getId));
    }
}
