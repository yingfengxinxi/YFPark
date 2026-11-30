/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.billcategory;

import cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.billcategory.vo.BillCategoryListReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.billcategory.vo.BillCategoryRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.billcategory.vo.BillCategorySaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.billcategory.BillCategoryDO;
import cn.sdyingfeng.yfpark.module.bus.service.billcategory.BillCategoryService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.annotation.Resource;
import jakarta.validation.Valid;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;

import static cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult.success;

@Tag(name = "管理后台 - 账单类型")
@RestController
@RequestMapping("/bus/bill-category")
@Validated
public class BillCategoryController {

    @Resource
    private BillCategoryService billCategoryService;

    /**
     * 创建账单类型
     *
     * @param createReqVO {@code BillCategorySaveReqVO}
     * @return {@code CommonResult<Long>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PostMapping("/create")
    @Operation(summary = "创建账单类型")
    public CommonResult<Long> createBillCategory(@Valid @RequestBody BillCategorySaveReqVO createReqVO) {
        return success(billCategoryService.createBillCategory(createReqVO));
    }

    /**
     * 更新账单类型
     *
     * @param updateReqVO {@code BillCategorySaveReqVO}
     * @return {@code CommonResult<Boolean>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PutMapping("/update")
    @Operation(summary = "更新账单类型")
    public CommonResult<Boolean> updateBillCategory(@Valid @RequestBody BillCategorySaveReqVO updateReqVO) {
        billCategoryService.updateBillCategory(updateReqVO);
        return success(true);
    }

    /**
     * 删除账单类型
     *
     * @param id {@code Long}
     * @return {@code CommonResult<Boolean>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @DeleteMapping("/delete")
    @Operation(summary = "删除账单类型")
    @Parameter(name = "id", description = "编号", required = true)
    public CommonResult<Boolean> deleteBillCategory(@RequestParam("id") Long id) {
        billCategoryService.deleteBillCategory(id);
        return success(true);
    }

    /**
     * 获得账单类型
     *
     * @param id {@code Long}
     * @return {@code CommonResult<BillCategoryRespVO>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/get")
    @Operation(summary = "获得账单类型")
    @Parameter(name = "id", description = "编号", required = true, example = "1024")
    public CommonResult<BillCategoryRespVO> getBillCategory(@RequestParam("id") Long id) {
        BillCategoryDO billCategory = billCategoryService.getBillCategory(id);
        return success(BeanUtils.toBean(billCategory, BillCategoryRespVO.class));
    }

    /**
     * 获得账单类型列表（平铺数据，树构建由前端 handleTree 完成）
     *
     * @param listReqVO {@code BillCategoryListReqVO}
     * @return {@code CommonResult<List<BillCategoryRespVO>>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/list")
    @Operation(summary = "获得账单类型列表")
    public CommonResult<List<BillCategoryRespVO>> getBillCategoryList(@Valid BillCategoryListReqVO listReqVO) {
        List<BillCategoryDO> list = billCategoryService.getBillCategoryList(listReqVO);
        return success(BeanUtils.toBean(list, BillCategoryRespVO.class));
    }

}
