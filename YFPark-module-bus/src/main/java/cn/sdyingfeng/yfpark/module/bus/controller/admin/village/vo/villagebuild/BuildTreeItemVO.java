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

/**
 * 楼宇树选择器 - 楼宇节点 VO
 *
 * @author YFPark
 */
@Schema(description = "管理后台 - 楼宇树选择器楼宇节点 VO")
@Data
public class BuildTreeItemVO {

    @Schema(description = "楼宇ID")
    private Long id;

    @Schema(description = "楼宇名称")
    private String buildName;

    @Schema(description = "所属项目ID")
    private Long villageId;
}
