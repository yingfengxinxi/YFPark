/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.crm.service.permission.bo;

import cn.sdyingfeng.yfpark.framework.common.validation.InEnum;
import cn.sdyingfeng.yfpark.module.crm.enums.common.CrmBizTypeEnum;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

/**
 * CRM 负责人变更记录 Create Req BO
 *
 * @author YFPark
 */
@Data
public class CrmOwnerRecordCreateReqBO {

    /**
     * CRM 业务类型
     */
    @NotNull(message = "CRM 业务类型不能为空")
    @InEnum(CrmBizTypeEnum.class)
    private Integer bizType;

    /**
     * CRM 业务编号
     */
    @NotNull(message = "CRM 业务编号不能为空")
    private Long bizId;

    /**
     * 变更前负责人
     */
    private Long preOwnerUserId;

    /**
     * 变更后负责人
     */
    private Long postOwnerUserId;

}
