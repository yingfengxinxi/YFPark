/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village;

import lombok.Data;


/**
 * @date 2025-06-01 18:49
 * @desc 房间面积统计
 */
@Data
public class DistributionOfResourceHouseTypesDO {
    /**
     * 面积
     */
    private String areaRange;

    /**
     * 数量
     */
    private Integer roomCount;
}
