/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.billcategory.vo;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Data;

@Schema(description = "管理后台 - 账单类型新增/修改 Request VO")
@Data
public class BillCategorySaveReqVO {

    @Schema(description = "编号", example = "1")
    private Long id;

    @Schema(description = "父级类型编号，顶级传 0 或不传", example = "0")
    private Long parentId;

    @Schema(description = "类型编码，全局唯一", requiredMode = Schema.RequiredMode.REQUIRED, example = "RENT")
    @NotEmpty(message = "类型编码不能为空")
    @Size(max = 50, message = "类型编码长度不能超过 50 个字符")
    private String code;

    @Schema(description = "类型名称", requiredMode = Schema.RequiredMode.REQUIRED, example = "房租")
    @NotEmpty(message = "类型名称不能为空")
    @Size(max = 50, message = "类型名称长度不能超过 50 个字符")
    private String name;

    @Schema(description = "备注", example = "写字楼租金")
    @Size(max = 255, message = "备注长度不能超过 255 个字符")
    private String remark;

    @Schema(description = "排序值", example = "1")
    private Integer sort;

    @Schema(description = "状态（0开启，1停用）", requiredMode = Schema.RequiredMode.REQUIRED, example = "0")
    @NotNull(message = "状态不能为空")
    private Integer status;

}
