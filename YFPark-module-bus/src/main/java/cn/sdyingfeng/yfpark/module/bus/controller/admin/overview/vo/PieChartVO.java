/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.overview.vo;

import lombok.Data;


/**
 * @date 2025-06-04 19:02
 * @desc 通用饼图/散点图VO/通用2字段DTO
 */
@Data
public class PieChartVO {
    /**
     * 名称
     */
    private String name;

    /**
     * 值
     */
    private String value;
}
