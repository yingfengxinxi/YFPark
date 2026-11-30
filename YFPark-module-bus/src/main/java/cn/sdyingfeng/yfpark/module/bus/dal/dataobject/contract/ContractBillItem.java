/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.dataobject.contract;

import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDate;

/**
 * 合同账单明细（存储于 bus_contract.bill_json）
 */
@Data
public class ContractBillItem {

    /**
     * 费用类型id
     */
    private Long feeCategoryId;
    /**
     * 账期开始
     */
    private LocalDate billStartDate;
    /**
     * 账期结束
     */
    private LocalDate billEndDate;
    /**
     * 付款日
     */
    private LocalDate payDate;
    /**
     * 计税规则：1含税 2不含税
     */
    private Integer taxRule;
    /**
     * 税率%
     */
    private BigDecimal taxRate;
    /**
     * 含税金额(元)
     */
    private BigDecimal amountWithTax;
    /**
     * 不含税金额(元)
     */
    private BigDecimal amountWithoutTax;
    /**
     * 税额(元)
     */
    private BigDecimal taxAmount;
    /**
     * 备注
     */
    private String remark;
    /**
     * 排序
     */
    private Integer sort;

}
