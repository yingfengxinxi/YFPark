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

import cn.sdyingfeng.yfpark.framework.mybatis.core.type.StringListTypeHandler;
import cn.sdyingfeng.yfpark.framework.tenant.core.db.TenantBaseDO;
import com.baomidou.mybatisplus.annotation.KeySequence;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.extension.handlers.JacksonTypeHandler;
import lombok.*;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

/**
 * 合同 DO
 */
@TableName(value = "bus_contract", autoResultMap = true)
@KeySequence("bus_contract_seq")
@Data
@EqualsAndHashCode(callSuper = true)
@ToString(callSuper = true)
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ContractDO extends TenantBaseDO {

    /**
     * 编号
     */
    @TableId
    private Long id;
    /**
     * 机构id
     */
    private Long orgId;
    /**
     * 合同编号
     */
    private String contractNo;
    /**
     * 合同名称
     */
    private String contractName;
    /**
     * 合同类型（字典 bus_contract_type）
     */
    private String contractType;
    /**
     * 合同状态（字典 bus_contract_status）
     */
    private String status;
    /**
     * 签约公司id（可空）
     */
    private Long companyId;
    /**
     * 客户(企业)id
     */
    private Long customerId;
    /**
     * 房间id
     */
    private Long roomId;
    /**
     * 计租面积(㎡)
     */
    private BigDecimal rentalArea;
    /**
     * 签约人
     */
    private String signer;
    /**
     * 跟进人id
     */
    private Long followerId;
    /**
     * 签约日期
     */
    private LocalDate signDate;
    /**
     * 合同开始日期
     */
    private LocalDate startDate;
    /**
     * 合同结束日期
     */
    private LocalDate endDate;
    /**
     * 经办人id
     */
    private Long handlerId;
    /**
     * 经办人姓名
     */
    private String handlerName;
    /**
     * 审核人id
     */
    private Long auditUserId;
    /**
     * 审核时间
     */
    private LocalDateTime auditTime;
    /**
     * 驳回原因
     */
    private String rejectReason;
    /**
     * 合同附件地址
     */
    @TableField(typeHandler = StringListTypeHandler.class)
    private List<String> fileUrls;
    /**
     * 账单明细
     */
    @TableField(value = "bill_json", typeHandler = JacksonTypeHandler.class)
    private List<ContractBillItem> billJson;
    /**
     * 备注
     */
    private String remark;

    // ========== 以下为非表字段，查询时回填 ==========

    /**
     * 所属项目id（由房间反查）
     */
    @TableField(exist = false)
    private Long villageId;
    /**
     * 项目名称
     */
    @TableField(exist = false)
    private String villageName;
    /**
     * 房间名称
     */
    @TableField(exist = false)
    private String roomName;
    /**
     * 客户名称
     */
    @TableField(exist = false)
    private String customerName;

}
