/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.customer.vo;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Data;

@Schema(description = "管理后台 - 客户新增/修改 Request VO")
@Data
public class BusCustomerSaveReqVO {

    @Schema(description = "编号", example = "1")
    private Long id;

    @Schema(description = "园区id", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotNull(message = "园区不能为空")
    private Long villageId;

    @Schema(description = "企业名称", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotEmpty(message = "企业名称不能为空")
    @Size(max = 100, message = "企业名称长度不能超过 100 个字符")
    private String name;

    @Schema(description = "企业简称")
    @Size(max = 50, message = "企业简称长度不能超过 50 个字符")
    private String shortName;

    @Schema(description = "统一社会信用代码")
    @Size(max = 32, message = "信用代码长度不能超过 32 个字符")
    private String creditCode;

    @Schema(description = "法人")
    @Size(max = 32, message = "法人长度不能超过 32 个字符")
    private String legalPerson;

    @Schema(description = "主联系人")
    @Size(max = 32, message = "主联系人长度不能超过 32 个字符")
    private String contactPerson;

    @Schema(description = "联系人电话")
    @Size(max = 20, message = "联系人电话长度不能超过 20 个字符")
    private String contactMobile;

    @Schema(description = "企业邮箱")
    @Email(message = "企业邮箱格式不正确")
    @Size(max = 64, message = "企业邮箱长度不能超过 64 个字符")
    private String email;

    @Schema(description = "状态：0 启用 1 禁用", example = "0")
    private Integer status;

    @Schema(description = "联系地址")
    @Size(max = 255, message = "联系地址长度不能超过 255 个字符")
    private String address;

    @Schema(description = "备注")
    @Size(max = 500, message = "备注长度不能超过 500 个字符")
    private String remark;
}
