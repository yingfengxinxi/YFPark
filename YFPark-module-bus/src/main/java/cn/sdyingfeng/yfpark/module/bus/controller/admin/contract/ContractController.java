/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.contract;

import cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.contract.vo.ContractAuditReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.contract.vo.ContractPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.contract.vo.ContractRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.contract.vo.ContractSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.contract.ContractDO;
import cn.sdyingfeng.yfpark.module.bus.service.contract.ContractService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.annotation.Resource;
import jakarta.validation.Valid;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import static cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult.success;

/**
 * 管理后台 - 合同
 */
@Tag(name = "管理后台 - 合同")
@RestController
@RequestMapping("/bus/contract")
@Validated
public class ContractController {

    @Resource
    private ContractService contractService;

    @PostMapping("/create")
    @Operation(summary = "创建合同")
    public CommonResult<Long> createContract(@Valid @RequestBody ContractSaveReqVO createReqVO) {
        return success(contractService.createContract(createReqVO));
    }

    @PutMapping("/update")
    @Operation(summary = "更新合同")
    public CommonResult<Boolean> updateContract(@Valid @RequestBody ContractSaveReqVO updateReqVO) {
        contractService.updateContract(updateReqVO);
        return success(true);
    }

    @DeleteMapping("/delete")
    @Operation(summary = "删除合同")
    @Parameter(name = "id", description = "编号", required = true)
    public CommonResult<Boolean> deleteContract(@RequestParam("id") Long id) {
        contractService.deleteContract(id);
        return success(true);
    }

    @GetMapping("/get")
    @Operation(summary = "获得合同")
    @Parameter(name = "id", description = "编号", required = true, example = "1")
    public CommonResult<ContractRespVO> getContract(@RequestParam("id") Long id) {
        ContractDO contract = contractService.getContract(id);
        ContractRespVO respVO = BeanUtils.toBean(contract, ContractRespVO.class);
        // 账单明细存储于 bill_json，单独映射
        respVO.setBillItems(contract.getBillJson());
        return success(respVO);
    }

    @GetMapping("/page")
    @Operation(summary = "获得合同分页")
    public CommonResult<PageResult<ContractRespVO>> getContractPage(@Valid ContractPageReqVO pageReqVO) {
        PageResult<ContractDO> pageResult = contractService.getContractPage(pageReqVO);
        PageResult<ContractRespVO> result = BeanUtils.toBean(pageResult, ContractRespVO.class);
        // 逐条补映射账单明细
        for (int i = 0; i < result.getList().size(); i++) {
            result.getList().get(i).setBillItems(pageResult.getList().get(i).getBillJson());
        }
        return success(result);
    }

    @PutMapping("/submit-audit")
    @Operation(summary = "提交审核")
    @Parameter(name = "id", description = "编号", required = true)
    public CommonResult<Boolean> submitAudit(@RequestParam("id") Long id) {
        contractService.submitAudit(id);
        return success(true);
    }

    @PutMapping("/audit")
    @Operation(summary = "审核合同")
    public CommonResult<Boolean> auditContract(@Valid @RequestBody ContractAuditReqVO reqVO) {
        contractService.auditContract(reqVO);
        return success(true);
    }

    @PutMapping("/void")
    @Operation(summary = "作废合同")
    @Parameter(name = "id", description = "编号", required = true)
    public CommonResult<Boolean> voidContract(@RequestParam("id") Long id) {
        contractService.voidContract(id);
        return success(true);
    }

    @PutMapping("/terminate")
    @Operation(summary = "退租")
    @Parameter(name = "id", description = "编号", required = true)
    public CommonResult<Boolean> terminateContract(@RequestParam("id") Long id) {
        contractService.terminateContract(id);
        return success(true);
    }

    @PutMapping("/expire")
    @Operation(summary = "标记到期")
    @Parameter(name = "id", description = "编号", required = true)
    public CommonResult<Boolean> expireContract(@RequestParam("id") Long id) {
        contractService.expireContract(id);
        return success(true);
    }

    @PostMapping("/renew")
    @Operation(summary = "续签合同")
    @Parameter(name = "id", description = "编号", required = true)
    public CommonResult<Long> renewContract(@RequestParam("id") Long id) {
        return success(contractService.renewContract(id));
    }

}
