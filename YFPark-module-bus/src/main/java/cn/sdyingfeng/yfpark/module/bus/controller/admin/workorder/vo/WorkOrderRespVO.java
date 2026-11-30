/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.workorder.vo;

import cn.idev.excel.annotation.ExcelIgnoreUnannotated;
import cn.idev.excel.annotation.ExcelProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.time.LocalDateTime;

@Schema(description = "管理后台 - 报事报修工单 Response VO")
@Data
@ExcelIgnoreUnannotated
public class WorkOrderRespVO {

    @Schema(description = "主键", example = "1024")
    @ExcelProperty("工单ID")
    private Long id;

    @Schema(description = "工单编号")
    @ExcelProperty("工单编号")
    private String orderNo;

    @Schema(description = "工单标题")
    @ExcelProperty("工单标题")
    private String title;

    @Schema(description = "工单类型")
    private String type;

    @Schema(description = "工单类型名称（导出用）", hidden = true)
    @ExcelProperty("工单类型")
    private String typeName;

    @Schema(description = "优先级")
    private String priority;

    @Schema(description = "优先级名称（导出用）", hidden = true)
    @ExcelProperty("优先级")
    private String priorityName;

    @Schema(description = "状态")
    private Integer status;

    @Schema(description = "状态名称（导出用）", hidden = true)
    @ExcelProperty("状态")
    private String statusName;

    @Schema(description = "项目id")
    private Long villageId;

    @Schema(description = "项目名称")
    @ExcelProperty("所属项目")
    private String villageName;

    @Schema(description = "楼宇id")
    private Long buildId;

    @Schema(description = "楼宇名称")
    @ExcelProperty("所属楼宇")
    private String buildName;

    @Schema(description = "房间id")
    private Long roomId;

    @Schema(description = "房间名称")
    @ExcelProperty("所属房间")
    private String roomName;

    @Schema(description = "企业id")
    private Long customerId;

    @Schema(description = "企业名称")
    @ExcelProperty("所属企业")
    private String customerName;

    @Schema(description = "报修人姓名")
    @ExcelProperty("报修人")
    private String reporterName;

    @Schema(description = "报修人手机号")
    @ExcelProperty("报修人手机号")
    private String reporterMobile;

    @Schema(description = "处理人id")
    private Long handlerId;

    @Schema(description = "处理人姓名")
    @ExcelProperty("处理人")
    private String handlerName;

    @Schema(description = "问题描述")
    @ExcelProperty("问题描述")
    private String description;

    @Schema(description = "备注")
    private String remark;

    @Schema(description = "提交时间")
    @ExcelProperty("提交时间")
    private LocalDateTime submitTime;

    @Schema(description = "派单时间")
    private LocalDateTime dispatchTime;

    @Schema(description = "接单时间")
    private LocalDateTime acceptTime;

    @Schema(description = "开始处理时间")
    private LocalDateTime startTime;

    @Schema(description = "处理完成时间")
    private LocalDateTime finishTime;

    @Schema(description = "验收关闭时间")
    private LocalDateTime closeTime;

    @Schema(description = "取消时间")
    private LocalDateTime cancelTime;

    @Schema(description = "评分")
    @ExcelProperty("评分")
    private Integer rating;

    @Schema(description = "评价内容")
    @ExcelProperty("评价内容")
    private String evaluateComment;

    @Schema(description = "评价时间")
    private LocalDateTime evaluateTime;

    @Schema(description = "评价人id")
    private Long evaluatorId;

    @Schema(description = "创建时间")
    @ExcelProperty("创建时间")
    private LocalDateTime createTime;
}
