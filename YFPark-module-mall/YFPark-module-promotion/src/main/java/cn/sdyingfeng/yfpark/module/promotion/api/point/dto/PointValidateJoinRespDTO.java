/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.promotion.api.point.dto;

import lombok.Data;

/**
 * 校验参与积分商城 Response DTO
 */
@Data
public class PointValidateJoinRespDTO {

    /**
     * 可兑换次数
     */
    private Integer count;
    /**
     * 所需兑换积分
     */
    private Integer point;
    /**
     * 所需兑换金额，单位：分
     */
    private Integer price;

}
