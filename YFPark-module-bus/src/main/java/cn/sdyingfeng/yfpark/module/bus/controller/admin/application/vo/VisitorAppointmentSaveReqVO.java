/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.application.vo;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.time.LocalDateTime;

@Schema(description = "管理后台 - 访客预约记录新增/修改 Request VO")
@Data
public class VisitorAppointmentSaveReqVO {

    @Schema(description = "主键", example = "1024")
    private Long id;

    @Schema(description = "姓名", requiredMode = Schema.RequiredMode.REQUIRED, example = "张三")
    @NotEmpty(message = "姓名不能为空")
    private String name;

    @Schema(description = "手机号码", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotEmpty(message = "手机号码不能为空")
    private String mobile;

    @Schema(description = "身份证号")
    private String cardId;

    @Schema(description = "所属公司")
    private String company;

    @Schema(description = "申请事由")
    private String reason;

    @Schema(description = "项目id")
    private String villageIds;

    @Schema(description = "楼宇id")
    private String buildIds;

    @Schema(description = "房间id")
    private String roomIds;

    @Schema(description = "楼宇绑定信息")
    private String buildInfo;

    @Schema(description = "拜访开始时间", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotNull(message = "拜访开始时间不能为空")
    private LocalDateTime startTime;

    @Schema(description = "拜访结束时间", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotNull(message = "拜访结束时间不能为空")
    private LocalDateTime endTime;

    @Schema(description = "车牌号")
    private String numberplate;

    @Schema(description = "状态 0待审核 1同意 2拒绝 4撤销", example = "0")
    private Integer status;

    @Schema(description = "备注")
    private String remark;

    @Schema(description = "来源 0后台 1租客端", example = "0")
    private Integer source;

    @Schema(description = "住户名称")
    private String householdName;

    @Schema(description = "住户手机号")
    private String householdMobile;

}
