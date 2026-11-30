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
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Schema(description = "管理后台 - 账单 Response VO")
@Data
public class BillRespVO {

    @Schema(description = "编号", requiredMode = Schema.RequiredMode.REQUIRED, example = "1")
    private Long id;

    @Schema(description = "机构id", example = "1959")
    private Long orgId;

    @Schema(description = "所属项目id", example = "1")
    private Long villageId;

    @Schema(description = "项目名称", example = "青云科技园")
    private String villageName;

    @Schema(description = "关联合同id，可空", example = "1")
    private Long contractId;

    @Schema(description = "房间id，可空", example = "1")
    private Long roomId;

    @Schema(description = "房间名称", example = "A座101")
    private String roomName;

    @Schema(description = "企业(客户)id，可空", example = "1")
    private Long customerId;

    @Schema(description = "企业名称", example = "某某科技有限公司")
    private String customerName;

    @Schema(description = "费用类型id", requiredMode = Schema.RequiredMode.REQUIRED, example = "1")
    private Long feeCategoryId;

    @Schema(description = "费用类型名称", example = "房租")
    private String feeCategoryName;

    @Schema(description = "账期开始", example = "2026-11-01")
    private LocalDate billStartDate;

    @Schema(description = "账期结束", example = "2026-11-30")
    private LocalDate billEndDate;

    @Schema(description = "付款日", example = "2026-11-15")
    private LocalDate payDate;

    @Schema(description = "计税规则：1含税 2不含税", requiredMode = Schema.RequiredMode.REQUIRED, example = "1")
    private Integer taxRule;

    @Schema(description = "税率%", requiredMode = Schema.RequiredMode.REQUIRED, example = "6")
    private BigDecimal taxRate;

    @Schema(description = "应付含税金额(元)", requiredMode = Schema.RequiredMode.REQUIRED, example = "10000")
    private BigDecimal amountWithTax;

    @Schema(description = "不含税金额(元)", requiredMode = Schema.RequiredMode.REQUIRED, example = "9433.96")
    private BigDecimal amountWithoutTax;

    @Schema(description = "税额(元)", requiredMode = Schema.RequiredMode.REQUIRED, example = "566.04")
    private BigDecimal taxAmount;

    @Schema(description = "实际收款金额(元)", example = "10000")
    private BigDecimal actualAmount;

    @Schema(description = "实际收款日期", example = "2026-11-13")
    private LocalDate actualPayDate;

    @Schema(description = "状态：0未支付 1已支付 2已作废", requiredMode = Schema.RequiredMode.REQUIRED, example = "0")
    private Integer status;

    @Schema(description = "备注", example = "11月房租")
    private String remark;

    @Schema(description = "创建时间")
    private LocalDateTime createTime;

}
