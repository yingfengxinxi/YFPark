/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.bill.vo;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageParam;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.ToString;
import org.springframework.format.annotation.DateTimeFormat;

import java.time.LocalDate;

import static cn.sdyingfeng.yfpark.framework.common.util.date.DateUtils.FORMAT_YEAR_MONTH_DAY;

@Schema(description = "管理后台 - 账单分页 Request VO")
@Data
@EqualsAndHashCode(callSuper = true)
@ToString(callSuper = true)
public class BillPageReqVO extends PageParam {

    @Schema(description = "所属项目id", example = "1")
    private Long villageId;

    @Schema(description = "关联合同id", example = "1")
    private Long contractId;

    @Schema(description = "费用类型id（查询该类型及其子孙类型下的账单）", example = "1")
    private Long feeCategoryId;

    @Schema(description = "计税规则：1含税 2不含税", example = "1")
    private Integer taxRule;

    @Schema(description = "状态：0未支付 1已支付 2已作废", example = "0")
    private Integer status;

    @Schema(description = "账期开始范围")
    @DateTimeFormat(pattern = FORMAT_YEAR_MONTH_DAY)
    private LocalDate[] billStartDate;

    @Schema(description = "账期结束范围")
    @DateTimeFormat(pattern = FORMAT_YEAR_MONTH_DAY)
    private LocalDate[] billEndDate;

    @Schema(description = "付款日范围")
    @DateTimeFormat(pattern = FORMAT_YEAR_MONTH_DAY)
    private LocalDate[] payDate;

}
