/*
* +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.dataobject.bill;

import cn.sdyingfeng.yfpark.framework.tenant.core.db.TenantBaseDO;
import com.baomidou.mybatisplus.annotation.KeySequence;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDate;

/**
 * 账单 DO
 */
@TableName("bus_bill")
@KeySequence("bus_bill_seq") // 用于 Oracle、PostgreSQL、Kingbase、DB2、H2 数据库的主键自增。如果是 MySQL 等数据库，可不写。
@Data
@EqualsAndHashCode(callSuper = true)
@ToString(callSuper = true)
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class BillDO extends TenantBaseDO {

    /**
     * 计税规则 - 含税
     */
    public static final Integer TAX_RULE_WITH_TAX = 1;
    /**
     * 计税规则 - 不含税
     */
    public static final Integer TAX_RULE_WITHOUT_TAX = 2;

    /**
     * 状态 - 未支付
     */
    public static final Integer STATUS_UNPAID = 0;
    /**
     * 状态 - 已支付
     */
    public static final Integer STATUS_PAID = 1;
    /**
     * 状态 - 已作废
     */
    public static final Integer STATUS_VOIDED = 2;

    /**
     * 编号
     */
    @TableId
    private Long id;
    /**
     * 机构ID
     */
    private Long orgId;
    /**
     * 所属项目id
     */
    private Long villageId;
    /**
     * 项目名称（非表字段，查询时填充）
     */
    @TableField(exist = false)
    private String villageName;
    /**
     * 关联合同id，可空（其他模块使用时可不传）
     */
    private Long contractId;
    /**
     * 房间id，关联 village_room，可空
     */
    private Long roomId;
    /**
     * 房间名称（非表字段，查询时填充）
     */
    @TableField(exist = false)
    private String roomName;
    /**
     * 企业(客户)id，关联 bus_customer，可空
     */
    private Long customerId;
    /**
     * 企业名称（非表字段，查询时填充）
     */
    @TableField(exist = false)
    private String customerName;
    /**
     * 费用类型id，关联 bus_bill_category
     */
    private Long feeCategoryId;
    /**
     * 费用类型名称（冗余，列表展示用）
     */
    private String feeCategoryName;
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
     * 应付含税金额(元)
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
     * 实际收款金额(元)
     */
    private BigDecimal actualAmount;
    /**
     * 实际收款日期
     */
    private LocalDate actualPayDate;
    /**
     * 状态：0未支付 1已支付 2已作废
     */
    private Integer status;
    /**
     * 备注
     */
    private String remark;

}
