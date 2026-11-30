/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.promotion.api.combination.dto;

import lombok.Data;

/**
 * 校验参与拼团 Response DTO
 *
 * @author YFPark
 */
@Data
public class CombinationValidateJoinRespDTO {

    /**
     * 砍价活动编号
     */
    private Long activityId;
    /**
     * 砍价活动名称
     */
    private String name;

    /**
     * 拼团金额
     */
    private Integer combinationPrice;

}
