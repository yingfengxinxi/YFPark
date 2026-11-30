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

@Schema(description = "管理后台 - 账单类型列表 Request VO")
@Data
public class BillCategoryListReqVO {

    @Schema(description = "类型名称，模糊匹配", example = "房租")
    private String name;

    @Schema(description = "类型编码，模糊匹配", example = "RENT")
    private String code;

    @Schema(description = "状态（0开启，1停用）", example = "0")
    private Integer status;

}
