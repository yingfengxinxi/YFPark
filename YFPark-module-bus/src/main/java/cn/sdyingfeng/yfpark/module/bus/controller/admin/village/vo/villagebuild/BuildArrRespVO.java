/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.villagebuild;

import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.BuildRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.VillageCollectionRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.VillageRespVO;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.util.List;

/**
 * @ClassName BuildArr
 * @Description TODO
 * @Author SUNk
 * @Date 2024/6/20 17:34
 * @ModifyDate 2024/6/20 17:34
 * @Version 1.0
 */
@Data
public class BuildArrRespVO {
    @Schema(description = "项目集合")
    private List<VillageRespVO> villageList;

    @Schema(description = "建筑集合")
    private List<BuildRespVO> villageBuildList;

    @Schema(description = "合并后的项目集合")
    private List<VillageRespVO> villageRespVOS;

    @Schema(description = "用户建筑集合列表")
    private List<VillageCollectionRespVO> villageCollectionRespVOS;
}
