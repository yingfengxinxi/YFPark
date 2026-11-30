/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.service.workorder;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.workorder.vo.WorkOrderActionReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.workorder.vo.WorkOrderPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.workorder.vo.WorkOrderRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.workorder.vo.WorkOrderSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.workorder.WorkOrderDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.workorder.WorkOrderLogDO;

import java.util.List;

/**
 * 报事报修工单 Service 接口
 */
public interface WorkOrderService {

    /** 创建工单 */
    Long createWorkOrder(WorkOrderSaveReqVO createReqVO);

    /** 更新工单（仅已提交状态） */
    void updateWorkOrder(WorkOrderSaveReqVO updateReqVO);

    /** 删除工单 */
    void deleteWorkOrder(Long id);

    /** 获得工单详情 */
    WorkOrderDO getWorkOrder(Long id);

    /** 获得工单分页 */
    PageResult<WorkOrderDO> getWorkOrderPage(WorkOrderPageReqVO pageReqVO);

    /** 派单 */
    void dispatchWorkOrder(WorkOrderActionReqVO reqVO);

    /** 接单 */
    void acceptWorkOrder(WorkOrderActionReqVO reqVO);

    /** 开始处理 */
    void startWorkOrder(WorkOrderActionReqVO reqVO);

    /** 处理完成 */
    void finishWorkOrder(WorkOrderActionReqVO reqVO);

    /** 验收关闭 */
    void closeWorkOrder(WorkOrderActionReqVO reqVO);

    /** 取消 */
    void cancelWorkOrder(WorkOrderActionReqVO reqVO);

    /** 退回（驳回） */
    void rejectWorkOrder(WorkOrderActionReqVO reqVO);

    /** 评价 */
    void evaluateWorkOrder(WorkOrderActionReqVO reqVO);

    /** 获得工单流转日志 */
    List<WorkOrderLogDO> getWorkOrderLogList(Long workOrderId);

    /** 填充项目/楼宇/房间名称 */
    void fillWorkOrderNames(List<WorkOrderRespVO> list);
}
