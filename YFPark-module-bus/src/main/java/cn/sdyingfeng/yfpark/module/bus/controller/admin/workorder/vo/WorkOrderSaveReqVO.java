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
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Schema(description = "管理后台 - 报事报修工单新增/修改 Request VO")
@Data
public class WorkOrderSaveReqVO {

    @Schema(description = "主键", example = "1024")
    private Long id;

    @Schema(description = "工单标题", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotEmpty(message = "工单标题不能为空")
    private String title;

    @Schema(description = "工单类型", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotEmpty(message = "工单类型不能为空")
    private String type;

    @Schema(description = "优先级", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotEmpty(message = "优先级不能为空")
    private String priority;

    @Schema(description = "项目id", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotNull(message = "所属项目不能为空")
    private Long villageId;

    @Schema(description = "楼宇id")
    private Long buildId;

    @Schema(description = "房间id")
    private Long roomId;

    @Schema(description = "企业id（关联客户管理）")
    private Long customerId;

    @Schema(description = "报修人姓名", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotEmpty(message = "报修人姓名不能为空")
    private String reporterName;

    @Schema(description = "报修人手机号", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotEmpty(message = "报修人手机号不能为空")
    private String reporterMobile;

    @Schema(description = "问题描述")
    private String description;

    @Schema(description = "备注")
    private String remark;
}
