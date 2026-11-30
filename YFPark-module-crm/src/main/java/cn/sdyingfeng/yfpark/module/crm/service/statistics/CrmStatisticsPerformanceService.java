/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.crm.service.statistics;



import cn.sdyingfeng.yfpark.module.crm.controller.admin.statistics.vo.performance.CrmStatisticsPerformanceReqVO;
import cn.sdyingfeng.yfpark.module.crm.controller.admin.statistics.vo.performance.CrmStatisticsPerformanceRespVO;
import cn.sdyingfeng.yfpark.module.crm.controller.admin.statistics.vo.performance.CrmStatisticsPerformanceSummaryRespVO;

import java.util.List;

/**
 * CRM 员工业绩统计 Service 接口
 *
 * @author YFPark
 */
public interface CrmStatisticsPerformanceService {

    /**
     * 员工签约合同数量分析
     *
     * @param performanceReqVO 排行参数
     * @return 员工签约合同数量排行分析
     */
    List<CrmStatisticsPerformanceRespVO> getContractCountPerformance(CrmStatisticsPerformanceReqVO performanceReqVO);

    /**
     * 员工签约合同金额分析
     *
     * @param performanceReqVO 排行参数
     * @return 员工签约合同金额分析
     */
    List<CrmStatisticsPerformanceRespVO> getContractPricePerformance(CrmStatisticsPerformanceReqVO performanceReqVO);

    /**
     * 员工获得回款金额分析
     *
     * @param performanceReqVO 排行参数
     * @return 员工获得回款金额分析
     */
    List<CrmStatisticsPerformanceRespVO> getReceivablePricePerformance(CrmStatisticsPerformanceReqVO performanceReqVO);

    /**
     * 员工合同汇总表
     *
     * @param performanceReqVO 排行参数
     * @return 员工合同汇总表
     */
    List<CrmStatisticsPerformanceSummaryRespVO> getContractSummary(CrmStatisticsPerformanceReqVO performanceReqVO);

}
