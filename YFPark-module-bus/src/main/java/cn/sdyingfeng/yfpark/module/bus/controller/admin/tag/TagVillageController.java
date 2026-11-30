/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.tag;

import cn.sdyingfeng.yfpark.framework.apilog.core.annotation.ApiAccessLog;
import cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageParam;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.framework.excel.core.util.ExcelUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.tag.vo.TagVillagePageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.tag.vo.TagVillageRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.tag.vo.TagVillageSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.tag.TagVillageDO;
import cn.sdyingfeng.yfpark.module.bus.service.tag.TagVillageService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.annotation.Resource;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.Valid;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import java.io.IOException;
import java.util.List;
import static cn.sdyingfeng.yfpark.framework.apilog.core.enums.OperateTypeEnum.EXPORT;
import static cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult.success;

@Tag(name = "管理后台 - 项目标签")
@RestController
@RequestMapping("/bus/tag-village")
@Validated
public class TagVillageController {

    @Resource
    private TagVillageService tagVillageService;

    /**
     * 创建项目标签
     *
     * @param createReqVO {@code TagVillageSaveReqVO}
     * @return {@code CommonResult<Long>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PostMapping("/create")
    @Operation(summary = "创建项目标签")
    @PreAuthorize("@ss.hasPermission('bus:tag-village:create')")
    public CommonResult<Long> createTagVillage(@Valid @RequestBody TagVillageSaveReqVO createReqVO) {
        return success(tagVillageService.createTagVillage(createReqVO));
    }

    /**
     * 更新项目标签
     *
     * @param updateReqVO {@code TagVillageSaveReqVO}
     * @return {@code CommonResult<Boolean>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PutMapping("/update")
    @Operation(summary = "更新项目标签")
    @PreAuthorize("@ss.hasPermission('bus:tag-village:update')")
    public CommonResult<Boolean> updateTagVillage(@Valid @RequestBody TagVillageSaveReqVO updateReqVO) {
        tagVillageService.updateTagVillage(updateReqVO);
        return success(true);
    }

    /**
     * 删除项目标签
     *
     * @param id {@code Long}
     * @return {@code CommonResult<Boolean>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @DeleteMapping("/delete")
    @Operation(summary = "删除项目标签")
    @Parameter(name = "id", description = "编号", required = true)
    @PreAuthorize("@ss.hasPermission('bus:tag-village:delete')")
    public CommonResult<Boolean> deleteTagVillage(@RequestParam("id") Long id) {
        tagVillageService.deleteTagVillage(id);
        return success(true);
    }

    /**
     * 获得项目标签
     *
     * @param id {@code Long}
     * @return {@code CommonResult<TagVillageRespVO>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/get")
    @Operation(summary = "获得项目标签")
    @Parameter(name = "id", description = "编号", required = true, example = "1024")
    public CommonResult<TagVillageRespVO> getTagVillage(@RequestParam("id") Long id) {
        TagVillageDO tagVillage = tagVillageService.getTagVillage(id);
        return success(BeanUtils.toBean(tagVillage, TagVillageRespVO.class));
    }

    /**
     * 获得项目标签分页
     *
     * @param pageReqVO {@code TagVillagePageReqVO}
     * @return {@code CommonResult<PageResult<TagVillageRespVO>>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/page")
    @Operation(summary = "获得项目标签分页")
    public CommonResult<PageResult<TagVillageRespVO>> getTagVillagePage(@Valid TagVillagePageReqVO pageReqVO) {
        PageResult<TagVillageDO> pageResult = tagVillageService.getTagVillagePage(pageReqVO);
        return success(BeanUtils.toBean(pageResult, TagVillageRespVO.class));
    }

    /**
     * 导出项目标签 Excel
     *
     * @param pageReqVO {@code TagVillagePageReqVO}
     * @param response {@code HttpServletResponse}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/export-excel")
    @Operation(summary = "导出项目标签 Excel")
    @PreAuthorize("@ss.hasPermission('bus:tag-village:export')")
    @ApiAccessLog(operateType = EXPORT)
    public void exportTagVillageExcel(@Valid TagVillagePageReqVO pageReqVO, HttpServletResponse response) throws IOException {
        pageReqVO.setPageSize(PageParam.PAGE_SIZE_NONE);
        List<TagVillageDO> list = tagVillageService.getTagVillagePage(pageReqVO).getList();
        ExcelUtils.write(response, "项目标签.xls", "数据", TagVillageRespVO.class, BeanUtils.toBean(list, TagVillageRespVO.class));
    }

    /**
     * 获得项目标签列表
     *
     * @param pageReqVO {@code TagVillagePageReqVO}
     * @return {@code CommonResult<List<TagVillageRespVO>>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/getList")
    @Operation(summary = "获得项目标签列表")
    public CommonResult<List<TagVillageRespVO>> getTagVillageList(@Valid TagVillagePageReqVO pageReqVO) {
        pageReqVO.setPageSize(PageParam.PAGE_SIZE_NONE);
        List<TagVillageDO> list = tagVillageService.getTagVillagePage(pageReqVO).getList();
        return success(BeanUtils.toBean(list, TagVillageRespVO.class));
    }
}
