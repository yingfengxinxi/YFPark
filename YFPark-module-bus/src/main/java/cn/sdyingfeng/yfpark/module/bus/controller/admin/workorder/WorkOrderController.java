/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.workorder;

import cn.hutool.core.util.StrUtil;
import cn.sdyingfeng.yfpark.framework.apilog.core.annotation.ApiAccessLog;
import cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageParam;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.framework.dict.core.DictFrameworkUtils;
import cn.sdyingfeng.yfpark.framework.excel.core.util.ExcelUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.workorder.vo.*;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.workorder.WorkOrderDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.workorder.WorkOrderLogDO;
import cn.sdyingfeng.yfpark.module.bus.enums.DictTypeConstants;
import cn.sdyingfeng.yfpark.module.bus.service.workorder.WorkOrderService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.annotation.Resource;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.Valid;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.io.IOException;
import java.util.Collections;
import java.util.List;

import static cn.sdyingfeng.yfpark.framework.apilog.core.enums.OperateTypeEnum.EXPORT;
import static cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult.success;

@Tag(name = "管理后台 - 报事报修工单")
@RestController
@RequestMapping("/bus/work-order")
@Validated
public class WorkOrderController {

    @Resource
    private WorkOrderService workOrderService;

    @PostMapping("/create")
    @Operation(summary = "创建工单")
    @PreAuthorize("@ss.hasPermission('bus:work-order:create')")
    public CommonResult<Long> createWorkOrder(@Valid @RequestBody WorkOrderSaveReqVO createReqVO) {
        return success(workOrderService.createWorkOrder(createReqVO));
    }

    @PutMapping("/update")
    @Operation(summary = "更新工单")
    @PreAuthorize("@ss.hasPermission('bus:work-order:update')")
    public CommonResult<Boolean> updateWorkOrder(@Valid @RequestBody WorkOrderSaveReqVO updateReqVO) {
        workOrderService.updateWorkOrder(updateReqVO);
        return success(true);
    }

    @DeleteMapping("/delete")
    @Operation(summary = "删除工单")
    @Parameter(name = "id", description = "编号", required = true)
    @PreAuthorize("@ss.hasPermission('bus:work-order:delete')")
    public CommonResult<Boolean> deleteWorkOrder(@RequestParam("id") Long id) {
        workOrderService.deleteWorkOrder(id);
        return success(true);
    }

    @GetMapping("/get")
    @Operation(summary = "获得工单详情")
    @Parameter(name = "id", description = "编号", required = true, example = "1024")
    @PreAuthorize("@ss.hasPermission('bus:work-order:query')")
    public CommonResult<WorkOrderRespVO> getWorkOrder(@RequestParam("id") Long id) {
        WorkOrderDO workOrder = workOrderService.getWorkOrder(id);
        WorkOrderRespVO respVO = BeanUtils.toBean(workOrder, WorkOrderRespVO.class);
        workOrderService.fillWorkOrderNames(Collections.singletonList(respVO));
        return success(respVO);
    }

    @GetMapping("/page")
    @Operation(summary = "获得工单分页")
    @PreAuthorize("@ss.hasPermission('bus:work-order:query')")
    public CommonResult<PageResult<WorkOrderRespVO>> getWorkOrderPage(@Valid WorkOrderPageReqVO pageReqVO) {
        PageResult<WorkOrderDO> pageResult = workOrderService.getWorkOrderPage(pageReqVO);
        PageResult<WorkOrderRespVO> result = BeanUtils.toBean(pageResult, WorkOrderRespVO.class);
        workOrderService.fillWorkOrderNames(result.getList());
        return success(result);
    }

    @GetMapping("/export-excel")
    @Operation(summary = "导出工单 Excel")
    @PreAuthorize("@ss.hasPermission('bus:work-order:export')")
    @ApiAccessLog(operateType = EXPORT)
    public void exportWorkOrderExcel(@Valid WorkOrderPageReqVO pageReqVO, HttpServletResponse response) throws IOException {
        pageReqVO.setPageSize(PageParam.PAGE_SIZE_NONE);
        List<WorkOrderDO> list = workOrderService.getWorkOrderPage(pageReqVO).getList();
        List<WorkOrderRespVO> respList = BeanUtils.toBean(list, WorkOrderRespVO.class);
        workOrderService.fillWorkOrderNames(respList);
        // 类型/优先级/状态转字典中文，字典缺失时回退显示原值
        respList.forEach(vo -> {
            vo.setTypeName(StrUtil.blankToDefault(
                    DictFrameworkUtils.parseDictDataLabel(DictTypeConstants.WORK_ORDER_TYPE, vo.getType()), vo.getType()));
            vo.setPriorityName(StrUtil.blankToDefault(
                    DictFrameworkUtils.parseDictDataLabel(DictTypeConstants.WORK_ORDER_PRIORITY, vo.getPriority()), vo.getPriority()));
            vo.setStatusName(StrUtil.blankToDefault(
                    DictFrameworkUtils.parseDictDataLabel(DictTypeConstants.WORK_ORDER_STATUS, vo.getStatus()),
                    String.valueOf(vo.getStatus())));
        });
        ExcelUtils.write(response, "报事报修工单.xls", "数据", WorkOrderRespVO.class, respList);
    }

    @PutMapping("/dispatch")
    @Operation(summary = "派单")
    @PreAuthorize("@ss.hasPermission('bus:work-order:dispatch')")
    public CommonResult<Boolean> dispatchWorkOrder(@Valid @RequestBody WorkOrderActionReqVO reqVO) {
        workOrderService.dispatchWorkOrder(reqVO);
        return success(true);
    }

    @PutMapping("/accept")
    @Operation(summary = "接单")
    @PreAuthorize("@ss.hasPermission('bus:work-order:accept')")
    public CommonResult<Boolean> acceptWorkOrder(@Valid @RequestBody WorkOrderActionReqVO reqVO) {
        workOrderService.acceptWorkOrder(reqVO);
        return success(true);
    }

    @PutMapping("/start")
    @Operation(summary = "开始处理")
    @PreAuthorize("@ss.hasPermission('bus:work-order:start')")
    public CommonResult<Boolean> startWorkOrder(@Valid @RequestBody WorkOrderActionReqVO reqVO) {
        workOrderService.startWorkOrder(reqVO);
        return success(true);
    }

    @PutMapping("/finish")
    @Operation(summary = "处理完成")
    @PreAuthorize("@ss.hasPermission('bus:work-order:finish')")
    public CommonResult<Boolean> finishWorkOrder(@Valid @RequestBody WorkOrderActionReqVO reqVO) {
        workOrderService.finishWorkOrder(reqVO);
        return success(true);
    }

    @PutMapping("/close")
    @Operation(summary = "验收关闭")
    @PreAuthorize("@ss.hasPermission('bus:work-order:close')")
    public CommonResult<Boolean> closeWorkOrder(@Valid @RequestBody WorkOrderActionReqVO reqVO) {
        workOrderService.closeWorkOrder(reqVO);
        return success(true);
    }

    @PutMapping("/cancel")
    @Operation(summary = "取消工单")
    @PreAuthorize("@ss.hasPermission('bus:work-order:cancel')")
    public CommonResult<Boolean> cancelWorkOrder(@Valid @RequestBody WorkOrderActionReqVO reqVO) {
        workOrderService.cancelWorkOrder(reqVO);
        return success(true);
    }

    @PutMapping("/reject")
    @Operation(summary = "退回工单")
    @PreAuthorize("@ss.hasPermission('bus:work-order:reject')")
    public CommonResult<Boolean> rejectWorkOrder(@Valid @RequestBody WorkOrderActionReqVO reqVO) {
        workOrderService.rejectWorkOrder(reqVO);
        return success(true);
    }

    @PutMapping("/evaluate")
    @Operation(summary = "评价工单")
    @PreAuthorize("@ss.hasPermission('bus:work-order:evaluate')")
    public CommonResult<Boolean> evaluateWorkOrder(@Valid @RequestBody WorkOrderActionReqVO reqVO) {
        workOrderService.evaluateWorkOrder(reqVO);
        return success(true);
    }

    @GetMapping("/log-list")
    @Operation(summary = "获得工单流转日志")
    @Parameter(name = "workOrderId", description = "工单编号", required = true)
    @PreAuthorize("@ss.hasPermission('bus:work-order:query')")
    public CommonResult<List<WorkOrderLogRespVO>> getWorkOrderLogList(@RequestParam("workOrderId") Long workOrderId) {
        List<WorkOrderLogDO> list = workOrderService.getWorkOrderLogList(workOrderId);
        return success(BeanUtils.toBean(list, WorkOrderLogRespVO.class));
    }
}
