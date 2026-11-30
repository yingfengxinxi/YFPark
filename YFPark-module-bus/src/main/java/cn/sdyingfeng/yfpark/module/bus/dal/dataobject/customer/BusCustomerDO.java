/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.dataobject.customer;

import cn.sdyingfeng.yfpark.framework.tenant.core.db.TenantBaseDO;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.*;

/**
 * 客户（企业）信息 DO
 */
@TableName("bus_customer")
@Data
@EqualsAndHashCode(callSuper = true)
@ToString(callSuper = true)
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class BusCustomerDO extends TenantBaseDO {

    /**
     * 主键
     */
    @TableId
    private Long id;
    /**
     * 园区id
     */
    private Long villageId;
    /**
     * 企业名称
     */
    private String name;
    /**
     * 企业简称
     */
    private String shortName;
    /**
     * 统一社会信用代码
     */
    private String creditCode;
    /**
     * 法人
     */
    private String legalPerson;
    /**
     * 主联系人
     */
    private String contactPerson;
    /**
     * 联系人电话
     */
    private String contactMobile;
    /**
     * 企业邮箱
     */
    private String email;
    /**
     * 状态：0 启用 1 禁用
     */
    private Integer status;
    /**
     * 联系地址
     */
    private String address;
    /**
     * 备注
     */
    private String remark;
}
