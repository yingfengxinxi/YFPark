/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.mysql.workorder;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.mybatis.core.mapper.BaseMapperX;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.workorder.vo.WorkOrderPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.workorder.WorkOrderDO;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.Select;

/**
 * 报事报修工单 Mapper
 *
 * 注意：类名加 Bus 前缀，避免与其他模块（如 MES 的 workOrderMapper）bean 名冲突
 */
@Mapper
public interface BusWorkOrderMapper extends BaseMapperX<WorkOrderDO> {

    /**
     * 分页查询工单
     */
    default PageResult<WorkOrderDO> selectPage(WorkOrderPageReqVO reqVO) {
        return selectPage(reqVO, new LambdaQueryWrapperX<WorkOrderDO>()
                .likeIfPresent(WorkOrderDO::getOrderNo, reqVO.getOrderNo())
                .likeIfPresent(WorkOrderDO::getTitle, reqVO.getTitle())
                .eqIfPresent(WorkOrderDO::getType, reqVO.getType())
                .eqIfPresent(WorkOrderDO::getPriority, reqVO.getPriority())
                .eqIfPresent(WorkOrderDO::getStatus, reqVO.getStatus())
                .eqIfPresent(WorkOrderDO::getVillageId, reqVO.getVillageId())
                .eqIfPresent(WorkOrderDO::getBuildId, reqVO.getBuildId())
                .eqIfPresent(WorkOrderDO::getHandlerId, reqVO.getHandlerId())
                .likeIfPresent(WorkOrderDO::getReporterName, reqVO.getReporterName())
                .likeIfPresent(WorkOrderDO::getReporterMobile, reqVO.getReporterMobile())
                .betweenIfPresent(WorkOrderDO::getSubmitTime, reqVO.getSubmitTime())
                .orderByDesc(WorkOrderDO::getId));
    }

    /**
     * 查询指定前缀下最新的工单编号（一次查询，避免循环统计）
     */
    @Select("SELECT order_no FROM bus_work_order WHERE order_no LIKE CONCAT(#{prefix}, '%') "
            + "ORDER BY CHAR_LENGTH(order_no) DESC, order_no DESC LIMIT 1")
    String selectLatestOrderNo(@Param("prefix") String prefix);
}
