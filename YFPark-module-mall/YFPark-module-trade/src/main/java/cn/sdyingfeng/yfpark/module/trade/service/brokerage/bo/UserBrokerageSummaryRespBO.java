/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.trade.service.brokerage.bo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 用户佣金合计 BO
 *
 * @author YFPark
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class UserBrokerageSummaryRespBO {

    /**
     * 用户编号
     */
    private Long userId;
    /**
     * 推广数量
     */
    private Integer count;
    /**
     * 佣金总额
     */
    private Integer price;

}
