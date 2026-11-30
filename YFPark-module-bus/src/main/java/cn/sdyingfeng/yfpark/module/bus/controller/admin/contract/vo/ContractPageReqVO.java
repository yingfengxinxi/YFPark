/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.contract.vo;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageParam;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;
import lombok.EqualsAndHashCode;
import org.springframework.format.annotation.DateTimeFormat;

import java.time.LocalDate;

@Schema(description = "管理后台 - 合同分页 Request VO")
@Data
@EqualsAndHashCode(callSuper = true)
public class ContractPageReqVO extends PageParam {

    @Schema(description = "合同编号", example = "HT202611140001")
    private String contractNo;

    @Schema(description = "合同名称", example = "XX公司租赁合同")
    private String contractName;

    @Schema(description = "合同类型（字典 bus_contract_type）", example = "rental")
    private String contractType;

    @Schema(description = "合同状态（字典 bus_contract_status）", example = "effective")
    private String status;

    @Schema(description = "客户(企业)id", example = "1")
    private Long customerId;

    @Schema(description = "签约日期范围")
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate[] signDate;

}
