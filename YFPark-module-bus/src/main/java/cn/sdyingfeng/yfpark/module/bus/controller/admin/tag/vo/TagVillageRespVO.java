/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.tag.vo;

import cn.idev.excel.annotation.ExcelIgnoreUnannotated;
import cn.idev.excel.annotation.ExcelProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.time.LocalDateTime;

@Schema(description = "管理后台 - 项目标签 Response VO")
@Data
@ExcelIgnoreUnannotated
public class TagVillageRespVO {

    @Schema(description = "编号", requiredMode = Schema.RequiredMode.REQUIRED, example = "2322")
    @ExcelProperty("编号")
    private Long id;

    @Schema(description = "机构ID", example = "15859")
    @ExcelProperty("机构ID")
    private Integer orgId;

    @Schema(description = "标签名称", example = "赵六")
    @ExcelProperty("标签名称")
    private String name;

    @Schema(description = "标签描述")
    @ExcelProperty("标签描述")
    private String descVillage;

    @Schema(description = "标签样式")
    @ExcelProperty("标签样式")
    private String color;

    @Schema(description = "状态，1启用，0禁用", requiredMode = Schema.RequiredMode.REQUIRED, example = "2")
    @ExcelProperty("状态，1启用，0禁用")
    private Integer status;

    @Schema(description = "创建时间")
    @ExcelProperty("创建时间")
    private LocalDateTime createTime;

}
