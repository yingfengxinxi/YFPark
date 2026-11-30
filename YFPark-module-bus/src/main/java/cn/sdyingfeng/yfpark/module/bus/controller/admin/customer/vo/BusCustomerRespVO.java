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
import lombok.Data;

import java.time.LocalDateTime;

@Schema(description = "管理后台 - 客户 Response VO")
@Data
public class BusCustomerRespVO {

    @Schema(description = "编号", example = "1")
    private Long id;

    @Schema(description = "园区id")
    private Long villageId;

    @Schema(description = "园区名称")
    private String villageName;

    @Schema(description = "企业名称")
    private String name;

    @Schema(description = "企业简称")
    private String shortName;

    @Schema(description = "统一社会信用代码")
    private String creditCode;

    @Schema(description = "法人")
    private String legalPerson;

    @Schema(description = "主联系人")
    private String contactPerson;

    @Schema(description = "联系人电话")
    private String contactMobile;

    @Schema(description = "企业邮箱")
    private String email;

    @Schema(description = "状态：0 启用 1 禁用")
    private Integer status;

    @Schema(description = "联系地址")
    private String address;

    @Schema(description = "备注")
    private String remark;

    @Schema(description = "创建时间")
    private LocalDateTime createTime;
}
