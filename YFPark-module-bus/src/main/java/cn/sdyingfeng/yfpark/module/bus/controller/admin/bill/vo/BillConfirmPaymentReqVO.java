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
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDate;

@Schema(description = "管理后台 - 账单确认收款 Request VO")
@Data
public class BillConfirmPaymentReqVO {

    @Schema(description = "账单编号", requiredMode = Schema.RequiredMode.REQUIRED, example = "1")
    @NotNull(message = "账单编号不能为空")
    private Long id;

    @Schema(description = "实际收款金额(元)", requiredMode = Schema.RequiredMode.REQUIRED, example = "10000")
    @NotNull(message = "实际收款金额不能为空")
    private BigDecimal actualAmount;

    @Schema(description = "实际收款日期", requiredMode = Schema.RequiredMode.REQUIRED, example = "2026-11-13")
    @NotNull(message = "实际收款日期不能为空")
    private LocalDate actualPayDate;

}
