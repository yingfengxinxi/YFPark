/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo;

import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.VillageDO;
import lombok.Data;

import java.util.List;

/**
 * @date 2025-09-11 17:29
 */
@Data
public class AllVillageTypeVO {
    private Long id;
    private String typeName;
    private List<AllVillageVO> villageDOS;
    @Data
    public static class AllVillageVO{
        private Long id;
        private String villageName;
        private List<AllBuildVO> allBuildVOS;
    }
    @Data
    public static class AllBuildVO{
        private Long id;
        private String buildName;
    }
}

