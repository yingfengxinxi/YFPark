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
public class BuildArrReqVO {
    @Schema(description = "项目集合")
    private List<Long> villageIdArr;

    @Schema(description = "建筑集合")
    private List<Long> buildArr;

    @Schema(description = "是否合并")
    private boolean mergeData;

    @Schema(description = "是否合并")
    private List<ProjectBuild> projectBuild;
}
