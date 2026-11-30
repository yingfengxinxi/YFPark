/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.service.contract;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.contract.vo.ContractAuditReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.contract.vo.ContractPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.contract.vo.ContractSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.contract.ContractDO;

/**
 * 合同 Service 接口
 */
public interface ContractService {

    /**
     * 创建合同（草稿）
     */
    Long createContract(ContractSaveReqVO createReqVO);

    /**
     * 修改合同（仅草稿/已驳回可改）
     */
    void updateContract(ContractSaveReqVO updateReqVO);

    /**
     * 删除合同（仅草稿/已驳回可删）
     */
    void deleteContract(Long id);

    /**
     * 获得合同详情（查询时顺带处理到期）
     */
    ContractDO getContract(Long id);

    /**
     * 获得合同分页（查询前先将到期合同置为已到期）
     */
    PageResult<ContractDO> getContractPage(ContractPageReqVO pageReqVO);

    /**
     * 提交审核
     */
    void submitAudit(Long id);

    /**
     * 审核（通过后合同生效并生成账单）
     */
    void auditContract(ContractAuditReqVO reqVO);

    /**
     * 作废合同
     */
    void voidContract(Long id);

    /**
     * 退租
     */
    void terminateContract(Long id);

    /**
     * 手动标记到期
     */
    void expireContract(Long id);

    /**
     * 续签（复制合同为草稿）
     */
    Long renewContract(Long id);

}
