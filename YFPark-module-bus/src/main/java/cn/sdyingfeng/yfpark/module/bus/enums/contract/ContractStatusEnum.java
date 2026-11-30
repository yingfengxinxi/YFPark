/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.enums.contract;

import lombok.AllArgsConstructor;
import lombok.Getter;

/**
 * 合同状态枚举（与字典 bus_contract_status 保持一致）
 */
@Getter
@AllArgsConstructor
public enum ContractStatusEnum {

    DRAFT("draft", "草稿"),
    AUDITING("auditing", "审核中"),
    EFFECTIVE("effective", "已生效"),
    REJECTED("rejected", "已驳回"),
    VOIDED("voided", "已作废"),
    EXPIRED("expired", "已到期"),
    TERMINATED("terminated", "已退租");

    /**
     * 状态值
     */
    private final String status;
    /**
     * 状态名称
     */
    private final String name;

}
