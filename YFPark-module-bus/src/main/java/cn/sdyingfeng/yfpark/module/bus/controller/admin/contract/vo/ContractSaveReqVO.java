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

import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.contract.ContractBillItem;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.List;

@Schema(description = "管理后台 - 合同新增/修改 Request VO")
@Data
public class ContractSaveReqVO {

    @Schema(description = "编号", example = "1")
    private Long id;

    @Schema(description = "机构id", example = "1959")
    private Long orgId;

    @Schema(description = "签约公司id（可空）", example = "1")
    private Long companyId;

    @Schema(description = "合同名称", requiredMode = Schema.RequiredMode.REQUIRED, example = "XX公司租赁合同")
    @NotBlank(message = "合同名称不能为空")
    @Size(max = 200, message = "合同名称长度不能超过 200 个字符")
    private String contractName;

    @Schema(description = "合同类型（字典 bus_contract_type）", requiredMode = Schema.RequiredMode.REQUIRED, example = "rental")
    @NotBlank(message = "合同类型不能为空")
    private String contractType;

    @Schema(description = "客户(企业)id", requiredMode = Schema.RequiredMode.REQUIRED, example = "1")
    @NotNull(message = "客户不能为空")
    private Long customerId;

    @Schema(description = "房间id", requiredMode = Schema.RequiredMode.REQUIRED, example = "1")
    @NotNull(message = "房间不能为空")
    private Long roomId;

    @Schema(description = "计租面积(㎡)", example = "120.00")
    private BigDecimal rentalArea;

    @Schema(description = "签约人", example = "张三")
    private String signer;

    @Schema(description = "跟进人id", example = "1")
    private Long followerId;

    @Schema(description = "签约日期", example = "2026-11-14")
    private LocalDate signDate;

    @Schema(description = "合同开始日期", example = "2026-11-14")
    private LocalDate startDate;

    @Schema(description = "合同结束日期", example = "2027-11-13")
    private LocalDate endDate;

    @Schema(description = "经办人id", example = "1")
    private Long handlerId;

    @Schema(description = "经办人姓名", example = "李四")
    private String handlerName;

    @Schema(description = "备注", example = "备注")
    @Size(max = 500, message = "备注长度不能超过 500 个字符")
    private String remark;

    @Schema(description = "合同附件地址")
    private List<String> fileUrls;

    @Schema(description = "账单明细")
    private List<ContractBillItem> billItems;

}
