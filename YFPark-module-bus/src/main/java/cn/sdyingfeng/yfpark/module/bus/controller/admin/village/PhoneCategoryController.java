/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.village;

import cn.sdyingfeng.yfpark.framework.apilog.core.annotation.ApiAccessLog;
import cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageParam;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.framework.excel.core.util.ExcelUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.PhoneCategoryPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.PhoneCategoryRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.PhoneCategorySaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.PhoneCategoryDO;
import cn.sdyingfeng.yfpark.module.bus.service.village.PhoneCategoryService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.annotation.Resource;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.Valid;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import java.io.IOException;
import java.util.List;
import static cn.sdyingfeng.yfpark.framework.apilog.core.enums.OperateTypeEnum.EXPORT;
import static cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult.success;

@Tag(name = "管理后台 - 项目电话类型")
@RestController
@RequestMapping("/bus/phone-category")
@Validated
public class PhoneCategoryController {

    @Resource
    private PhoneCategoryService phoneCategoryService;

    /**
     * 创建项目电话类型
     *
     * @param createReqVO {@code PhoneCategorySaveReqVO}
     * @return {@code CommonResult<Long>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PostMapping("/create")
    @Operation(summary = "创建项目电话类型")
    public CommonResult<Long> createPhoneCategory(@Valid @RequestBody PhoneCategorySaveReqVO createReqVO) {
        return success(phoneCategoryService.createPhoneCategory(createReqVO));
    }

    /**
     * 更新项目电话类型
     *
     * @param updateReqVO {@code PhoneCategorySaveReqVO}
     * @return {@code CommonResult<Boolean>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PutMapping("/update")
    @Operation(summary = "更新项目电话类型")
    public CommonResult<Boolean> updatePhoneCategory(@Valid @RequestBody PhoneCategorySaveReqVO updateReqVO) {
        phoneCategoryService.updatePhoneCategory(updateReqVO);
        return success(true);
    }

    /**
     * 删除项目电话类型
     *
     * @param id {@code Long}
     * @return {@code CommonResult<Boolean>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @DeleteMapping("/delete")
    @Operation(summary = "删除项目电话类型")
    @Parameter(name = "id", description = "编号", required = true)
    public CommonResult<Boolean> deletePhoneCategory(@RequestParam("id") Long id) {
        phoneCategoryService.deletePhoneCategory(id);
        return success(true);
    }

    /**
     * 获得项目电话类型
     *
     * @param id {@code Long}
     * @return {@code CommonResult<PhoneCategoryRespVO>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/get")
    @Operation(summary = "获得项目电话类型")
    @Parameter(name = "id", description = "编号", required = true, example = "1024")
    public CommonResult<PhoneCategoryRespVO> getPhoneCategory(@RequestParam("id") Long id) {
        PhoneCategoryDO phoneCategory = phoneCategoryService.getPhoneCategory(id);
        return success(BeanUtils.toBean(phoneCategory, PhoneCategoryRespVO.class));
    }

    /**
     * 获得项目电话类型分页
     *
     * @param pageReqVO {@code PhoneCategoryPageReqVO}
     * @return {@code CommonResult<PageResult<PhoneCategoryRespVO>>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/page")
    @Operation(summary = "获得项目电话类型分页")
    public CommonResult<PageResult<PhoneCategoryRespVO>> getPhoneCategoryPage(@Valid PhoneCategoryPageReqVO pageReqVO) {
        PageResult<PhoneCategoryDO> pageResult = phoneCategoryService.getPhoneCategoryPage(pageReqVO);
        return success(BeanUtils.toBean(pageResult, PhoneCategoryRespVO.class));
    }

    /**
     * 导出项目电话类型 Excel
     *
     * @param pageReqVO {@code PhoneCategoryPageReqVO}
     * @param response {@code HttpServletResponse}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/export-excel")
    @Operation(summary = "导出项目电话类型 Excel")
    @ApiAccessLog(operateType = EXPORT)
    public void exportPhoneCategoryExcel(@Valid PhoneCategoryPageReqVO pageReqVO, HttpServletResponse response) throws IOException {
        pageReqVO.setPageSize(PageParam.PAGE_SIZE_NONE);
        List<PhoneCategoryDO> list = phoneCategoryService.getPhoneCategoryPage(pageReqVO).getList();
        ExcelUtils.write(response, "项目电话类型.xls", "数据", PhoneCategoryRespVO.class, BeanUtils.toBean(list, PhoneCategoryRespVO.class));
    }

    /**
     * 获得项目电话类型分页
     *
     * @param pageReqVO {@code PhoneCategoryPageReqVO}
     * @return {@code CommonResult<PageResult<PhoneCategoryRespVO>>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/getpage")
    @Operation(summary = "获得项目电话类型分页")
    public CommonResult<PageResult<PhoneCategoryRespVO>> getPhoneCategoryVOPage(@Valid PhoneCategoryPageReqVO pageReqVO) {
        PageResult<PhoneCategoryRespVO> pageResult = phoneCategoryService.getPhoneCategoryVOPage(pageReqVO);
        return success(pageResult);
    }
}
