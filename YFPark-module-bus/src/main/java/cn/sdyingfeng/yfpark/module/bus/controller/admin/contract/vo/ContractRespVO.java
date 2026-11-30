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
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@Schema(description = "管理后台 - 合同 Response VO")
@Data
public class ContractRespVO {

    @Schema(description = "编号", example = "1")
    private Long id;

    @Schema(description = "机构id", example = "1959")
    private Long orgId;

    @Schema(description = "合同编号", example = "HT202611140001")
    private String contractNo;

    @Schema(description = "合同名称", example = "XX公司租赁合同")
    private String contractName;

    @Schema(description = "合同类型（字典 bus_contract_type）", example = "rental")
    private String contractType;

    @Schema(description = "合同状态（字典 bus_contract_status）", example = "effective")
    private String status;

    @Schema(description = "签约公司id", example = "1")
    private Long companyId;

    @Schema(description = "客户(企业)id", example = "1")
    private Long customerId;

    @Schema(description = "客户名称")
    private String customerName;

    @Schema(description = "房间id", example = "1")
    private Long roomId;

    @Schema(description = "房间名称")
    private String roomName;

    @Schema(description = "所属项目id", example = "1")
    private Long villageId;

    @Schema(description = "项目名称")
    private String villageName;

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

    @Schema(description = "审核人id", example = "1")
    private Long auditUserId;

    @Schema(description = "审核时间")
    private LocalDateTime auditTime;

    @Schema(description = "驳回原因")
    private String rejectReason;

    @Schema(description = "备注")
    private String remark;

    @Schema(description = "合同附件地址")
    private List<String> fileUrls;

    @Schema(description = "账单明细")
    private List<ContractBillItem> billItems;

    @Schema(description = "创建时间")
    private LocalDateTime createTime;

}
