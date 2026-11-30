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
import lombok.Data;

import java.time.LocalDateTime;

@Schema(description = "管理后台 - 账单类型 Response VO")
@Data
public class BillCategoryRespVO {

    @Schema(description = "编号", requiredMode = Schema.RequiredMode.REQUIRED, example = "1")
    private Long id;

    @Schema(description = "机构ID", example = "1959")
    private Long orgId;

    @Schema(description = "父级类型编号，顶级为 0", example = "0")
    private Long parentId;

    @Schema(description = "类型编码", requiredMode = Schema.RequiredMode.REQUIRED, example = "RENT")
    private String code;

    @Schema(description = "类型名称", requiredMode = Schema.RequiredMode.REQUIRED, example = "房租")
    private String name;

    @Schema(description = "备注", example = "写字楼租金")
    private String remark;

    @Schema(description = "排序值", example = "1")
    private Integer sort;

    @Schema(description = "状态（0开启，1停用）", requiredMode = Schema.RequiredMode.REQUIRED, example = "0")
    private Integer status;

    @Schema(description = "创建时间")
    private LocalDateTime createTime;

}
