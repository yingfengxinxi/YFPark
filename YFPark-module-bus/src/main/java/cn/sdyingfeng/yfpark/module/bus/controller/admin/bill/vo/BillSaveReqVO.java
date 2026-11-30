/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.bill.vo;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDate;

@Schema(description = "管理后台 - 账单新增/修改 Request VO")
@Data
public class BillSaveReqVO {

    @Schema(description = "编号", example = "1")
    private Long id;

    @Schema(description = "机构id", example = "1959")
    private Long orgId;

    @Schema(description = "所属项目id", example = "1")
    private Long villageId;

    @Schema(description = "关联合同id，可空", example = "1")
    private Long contractId;

    @Schema(description = "房间id，可空", example = "1")
    private Long roomId;

    @Schema(description = "企业(客户)id，可空", example = "1")
    private Long customerId;

    @Schema(description = "费用类型id", requiredMode = Schema.RequiredMode.REQUIRED, example = "1")
    @NotNull(message = "费用类型不能为空")
    private Long feeCategoryId;

    @Schema(description = "账期开始", example = "2026-11-01")
    private LocalDate billStartDate;

    @Schema(description = "账期结束", example = "2026-11-30")
    private LocalDate billEndDate;

    @Schema(description = "付款日", example = "2026-11-15")
    private LocalDate payDate;

    @Schema(description = "计税规则：1含税 2不含税", requiredMode = Schema.RequiredMode.REQUIRED, example = "1")
    @NotNull(message = "计税规则不能为空")
    private Integer taxRule;

    @Schema(description = "税率%", requiredMode = Schema.RequiredMode.REQUIRED, example = "6")
    @NotNull(message = "税率不能为空")
    private BigDecimal taxRate;

    @Schema(description = "含税金额(应收/元)，计税规则为含税时填写", example = "10000")
    private BigDecimal amountWithTax;

    @Schema(description = "不含税金额(元)，计税规则为不含税时填写", example = "9433.96")
    private BigDecimal amountWithoutTax;

    @Schema(description = "状态：0未支付 1已支付 2已作废", requiredMode = Schema.RequiredMode.REQUIRED, example = "0")
    @NotNull(message = "状态不能为空")
    private Integer status;

    @Schema(description = "备注", example = "11月房租")
    @Size(max = 255, message = "备注长度不能超过 255 个字符")
    private String remark;

}
