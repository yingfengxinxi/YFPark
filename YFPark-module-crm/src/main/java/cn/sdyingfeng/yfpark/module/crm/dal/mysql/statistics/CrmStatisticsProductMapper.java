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

import cn.sdyingfeng.yfpark.module.crm.controller.admin.statistics.vo.product.CrmStatisticsProductCategoryRespVO;
import cn.sdyingfeng.yfpark.module.crm.controller.admin.statistics.vo.product.CrmStatisticsProductReqVO;
import cn.sdyingfeng.yfpark.module.crm.controller.admin.statistics.vo.product.CrmStatisticsProductSalesRespVO;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

/**
 * CRM 产品分析 Mapper
 *
 * @author YFPark
 */
@Mapper
public interface CrmStatisticsProductMapper {

    /**
     * 获取产品销售情况统计
     *
     * @param reqVO 请求参数
     * @return 产品销售情况
     */
    List<CrmStatisticsProductSalesRespVO> selectProductSalesList(CrmStatisticsProductReqVO reqVO);

    /**
     * 获取产品分类销售分析
     *
     * @param reqVO 请求参数
     * @return 产品分类销售分析
     */
    List<CrmStatisticsProductCategoryRespVO> selectProductCategorySummary(CrmStatisticsProductReqVO reqVO);

}
