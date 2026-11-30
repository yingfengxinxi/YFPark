/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.crm.controller.admin.statistics;

import cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult;
import cn.sdyingfeng.yfpark.module.crm.controller.admin.statistics.vo.product.CrmStatisticsProductCategoryRespVO;
import cn.sdyingfeng.yfpark.module.crm.controller.admin.statistics.vo.product.CrmStatisticsProductReqVO;
import cn.sdyingfeng.yfpark.module.crm.controller.admin.statistics.vo.product.CrmStatisticsProductSalesRespVO;
import cn.sdyingfeng.yfpark.module.crm.service.statistics.CrmStatisticsProductService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.annotation.Resource;
import jakarta.validation.Valid;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

import static cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult.success;

@Tag(name = "管理后台 - CRM 产品统计")
@RestController
@RequestMapping("/crm/statistics-product")
@Validated
public class CrmStatisticsProductController {

    @Resource
    private CrmStatisticsProductService productService;

    @GetMapping("/get-product-sales-list")
    @Operation(summary = "获取产品销售情况统计")
    @PreAuthorize("@ss.hasPermission('crm:statistics-product:query')")
    public CommonResult<List<CrmStatisticsProductSalesRespVO>> getProductSalesList(@Valid CrmStatisticsProductReqVO reqVO) {
        return success(productService.getProductSalesList(reqVO));
    }

    @GetMapping("/get-product-category-summary")
    @Operation(summary = "获取产品分类销售分析")
    @PreAuthorize("@ss.hasPermission('crm:statistics-product:query')")
    public CommonResult<List<CrmStatisticsProductCategoryRespVO>> getProductCategorySummary(@Valid CrmStatisticsProductReqVO reqVO) {
        return success(productService.getProductCategorySummary(reqVO));
    }

}
