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

import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.villagebuild.BuildArrRespVO;
import cn.idev.excel.annotation.ExcelIgnoreUnannotated;
import cn.idev.excel.annotation.ExcelProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.time.LocalDateTime;

@Schema(description = "管理后台 - 项目集合表，方便快速选择 Response VO")
@Data
@ExcelIgnoreUnannotated
public class VillageCollectionRespVO {

    @Schema(description = "编号", requiredMode = Schema.RequiredMode.REQUIRED, example = "30355")
    @ExcelProperty("编号")
    private Long id;

    @Schema(description = "机构ID", example = "938")
    @ExcelProperty("机构ID")
    private Long orgId;

    @Schema(description = "用户ID", requiredMode = Schema.RequiredMode.REQUIRED, example = "1582")
    @ExcelProperty("用户ID")
    private Long uid;

    @Schema(description = "集合名称", requiredMode = Schema.RequiredMode.REQUIRED, example = "芋艿")
    @ExcelProperty("集合名称")
    private String collectionName;

    @Schema(description = "集合下的楼宇列表")
    @ExcelProperty("集合下的楼宇列表")
    private String collectionBuild;

    @Schema(description = "项目类型", example = "2")
    @ExcelProperty("项目类型")
    private String villageType;

    @Schema(description = "创建时间")
    @ExcelProperty("创建时间")
    private LocalDateTime createTime;

    @Schema(description = "建筑楼宇集合")
    private BuildArrRespVO villageAndBuild;

    @Schema(description = "集合下的楼宇列表名称")
    private String collectionBuildName;
}
