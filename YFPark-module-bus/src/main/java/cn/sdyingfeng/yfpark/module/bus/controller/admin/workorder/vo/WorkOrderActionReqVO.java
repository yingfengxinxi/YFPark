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

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Schema(description = "管理后台 - 报事报修工单操作 Request VO")
@Data
public class WorkOrderActionReqVO {

    @Schema(description = "工单id", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotNull(message = "工单id不能为空")
    private Long id;

    @Schema(description = "处理人id（派单时必填）")
    private Long handlerId;

    @Schema(description = "处理人姓名（派单时必填）")
    private String handlerName;

    @Schema(description = "操作备注")
    private String remark;

    @Schema(description = "评分 1-5（评价时必填）")
    @Min(value = 1, message = "评分范围为 1-5")
    @Max(value = 5, message = "评分范围为 1-5")
    private Integer rating;

    @Schema(description = "评价内容")
    private String evaluateComment;
}
