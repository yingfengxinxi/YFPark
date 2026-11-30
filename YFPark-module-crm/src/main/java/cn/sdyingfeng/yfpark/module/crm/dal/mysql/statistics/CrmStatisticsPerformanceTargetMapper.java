/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.crm.dal.mysql.statistics;

import cn.sdyingfeng.yfpark.module.crm.controller.admin.statistics.vo.performance.CrmStatisticsPerformanceTargetActualRespVO;
import cn.sdyingfeng.yfpark.module.crm.controller.admin.statistics.vo.performance.CrmStatisticsPerformanceTargetReqVO;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

/**
 * CRM 业绩目标完成情况 Mapper
 *
 * @author YFPark
 */
@Mapper
public interface CrmStatisticsPerformanceTargetMapper {

    /**
     * 按月统计合同金额
     *
     * @param reqVO 请求参数
     * @return 按月统计合同金额
     */
    List<CrmStatisticsPerformanceTargetActualRespVO> selectContractActualByMonth(CrmStatisticsPerformanceTargetReqVO reqVO);

    /**
     * 按月统计回款金额
     *
     * @param reqVO 请求参数
     * @return 按月统计回款金额
     */
    List<CrmStatisticsPerformanceTargetActualRespVO> selectReceivableActualByMonth(CrmStatisticsPerformanceTargetReqVO reqVO);

}
