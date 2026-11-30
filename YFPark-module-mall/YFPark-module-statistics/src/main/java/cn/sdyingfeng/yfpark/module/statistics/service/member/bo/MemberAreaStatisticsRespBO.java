/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.statistics.service.member.bo;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

@Schema(description = "管理后台 - 会员地区统计 Response BO")
@Data
public class MemberAreaStatisticsRespBO {

    /**
     * 省份编号
     */
    private Integer areaId;
    /**
     * 省份名称
     */
    private String areaName;

    /**
     * 会员数量
     */
    private Integer userCount;

    /**
     * 下单的会员数量
     */
    private Integer orderCreateUserCount;
    /**
     * 支付订单的会员数量
     */
    private Integer orderPayUserCount;

    /**
     * 订单支付金额，单位：分
     */
    private Integer orderPayPrice;

}
