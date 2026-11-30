/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.mysql.bill;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.mybatis.core.mapper.BaseMapperX;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.bill.vo.BillPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.bill.BillDO;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

/**
 * 账单 Mapper
 *
 * @author YFPark
 */
@Mapper
public interface BillMapper extends BaseMapperX<BillDO> {

    default PageResult<BillDO> selectPage(BillPageReqVO reqVO, List<Long> feeCategoryIds) {
        LambdaQueryWrapperX<BillDO> wrapper = new LambdaQueryWrapperX<BillDO>()
                .eqIfPresent(BillDO::getVillageId, reqVO.getVillageId())
                .eqIfPresent(BillDO::getContractId, reqVO.getContractId())
                .eqIfPresent(BillDO::getTaxRule, reqVO.getTaxRule())
                .eqIfPresent(BillDO::getStatus, reqVO.getStatus())
                .betweenIfPresent(BillDO::getBillStartDate, reqVO.getBillStartDate())
                .betweenIfPresent(BillDO::getBillEndDate, reqVO.getBillEndDate())
                .betweenIfPresent(BillDO::getPayDate, reqVO.getPayDate())
                .orderByDesc(BillDO::getId);
        // 传入类型 id 集合时按集合 IN 查询，否则按单个类型精确查询
        if (feeCategoryIds != null) {
            wrapper.in(BillDO::getFeeCategoryId, feeCategoryIds);
        } else {
            wrapper.eqIfPresent(BillDO::getFeeCategoryId, reqVO.getFeeCategoryId());
        }
        return selectPage(reqVO, wrapper);
    }

    /**
     * 统计合同下的账单数量（用于生效时幂等判断）
     */
    default Long selectCountByContractId(Long contractId) {
        return selectCount(new LambdaQueryWrapperX<BillDO>().eq(BillDO::getContractId, contractId));
    }

    /**
     * 查询合同下的账单列表（用于作废/退租）
     */
    default List<BillDO> selectListByContractId(Long contractId) {
        return selectList(new LambdaQueryWrapperX<BillDO>().eq(BillDO::getContractId, contractId));
    }

}
