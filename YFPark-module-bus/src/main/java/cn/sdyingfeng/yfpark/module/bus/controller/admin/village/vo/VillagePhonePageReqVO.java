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

import cn.sdyingfeng.yfpark.framework.common.pojo.PageParam;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.ToString;
import org.springframework.format.annotation.DateTimeFormat;

import java.time.LocalDateTime;

import static cn.sdyingfeng.yfpark.framework.common.util.date.DateUtils.FORMAT_YEAR_MONTH_DAY_HOUR_MINUTE_SECOND;

@Schema(description = "管理后台 - 项目电话分页 Request VO")
@Data
@EqualsAndHashCode(callSuper = true)
@ToString(callSuper = true)
public class VillagePhonePageReqVO extends PageParam {

    @Schema(description = "机构ID", example = "18628")
    private Integer orgId;

    @Schema(description = "项目ID", example = "4993")
    private Long villageId;

    @Schema(description = "分类ID", example = "23819")
    private Long catId;

    @Schema(description = "号码名称", example = "赵六")
    private String phoneName;

    @Schema(description = "号码")
    private String phone;

    @Schema(description = "排序值")
    private Integer sort;

    @Schema(description = "状态（1正常，0隐藏）", example = "2")
    private Integer status;

    @Schema(description = "紧急电话（1是，0否）")
    private Integer urgent;

    @Schema(description = "创建时间")
    @DateTimeFormat(pattern = FORMAT_YEAR_MONTH_DAY_HOUR_MINUTE_SECOND)
    private LocalDateTime[] createTime;

}
