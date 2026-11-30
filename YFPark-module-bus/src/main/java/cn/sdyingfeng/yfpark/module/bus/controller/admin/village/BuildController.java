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
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.BuildPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.BuildRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.BuildSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.BuildDO;
import cn.sdyingfeng.yfpark.module.bus.service.village.BuildService;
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

/**
 * 管理后台 - 项目楼栋
 */
@Tag(name = "管理后台 - 项目楼栋")
@RestController
@RequestMapping("/bus/build")
@Validated
public class BuildController {

    @Resource
    private BuildService buildService;

    @PostMapping("/create")
    @Operation(summary = "创建项目楼栋")
    @PreAuthorize("@ss.hasPermission('bus:build:create')")
    public CommonResult<Long> createBuild(@Valid @RequestBody BuildSaveReqVO createReqVO) {
        return success(buildService.createBuild(createReqVO));
    }

    @PutMapping("/update")
    @Operation(summary = "更新项目楼栋")
    @PreAuthorize("@ss.hasPermission('bus:build:update')")
    public CommonResult<Boolean> updateBuild(@Valid @RequestBody BuildSaveReqVO updateReqVO) {
        buildService.updateBuild(updateReqVO);
        return success(true);
    }

    @DeleteMapping("/delete")
    @Operation(summary = "删除项目楼栋")
    @Parameter(name = "id", description = "编号", required = true)
    @PreAuthorize("@ss.hasPermission('bus:build:delete')")
    public CommonResult<Boolean> deleteBuild(@RequestParam("id") Long id) {
        if (id != null && id == 0L) {
            return success(true);
        }
        buildService.deleteBuild(id);
        return success(true);
    }

    @GetMapping("/get")
    @Operation(summary = "获得项目楼栋")
    @Parameter(name = "id", description = "编号", required = true, example = "1024")
    public CommonResult<BuildRespVO> getBuild(@RequestParam("id") Long id) {
        return success(buildService.getBuild(id));
    }

    /**
     * 前端历史接口兼容：非 V2 合同版本无实时均价，直接复用普通查询
     */
    @GetMapping("/getForV2")
    @Operation(summary = "获得项目楼栋（兼容接口）")
    @Parameter(name = "id", description = "编号", required = true, example = "1024")
    public CommonResult<BuildRespVO> getBuildForV2(@RequestParam("id") Long id) {
        return success(buildService.getBuild(id));
    }

    @GetMapping("/page")
    @Operation(summary = "获得项目楼栋分页")
    public CommonResult<PageResult<BuildRespVO>> getBuildPage(@Valid BuildPageReqVO pageReqVO) {
        return success(buildService.getBuildVOPage(pageReqVO));
    }

    /**
     * 前端历史接口兼容：非 V2 合同版本无实时均价，直接复用普通查询
     */
    @GetMapping("/pageForV2")
    @Operation(summary = "获得项目楼栋分页（兼容接口）")
    public CommonResult<PageResult<BuildRespVO>> getBuildPageForV2(@Valid BuildPageReqVO pageReqVO) {
        return success(buildService.getBuildVOPage(pageReqVO));
    }

    @GetMapping("/export-excel")
    @Operation(summary = "导出项目楼栋 Excel")
    @PreAuthorize("@ss.hasPermission('bus:build:export')")
    @ApiAccessLog(operateType = EXPORT)
    public void exportBuildExcel(@Valid BuildPageReqVO pageReqVO, HttpServletResponse response) throws IOException {
        pageReqVO.setPageSize(PageParam.PAGE_SIZE_NONE);
        List<BuildDO> list = buildService.getBuildPage(pageReqVO).getList();
        ExcelUtils.write(response, "项目楼栋.xls", "数据", BuildRespVO.class, BeanUtils.toBean(list, BuildRespVO.class));
    }

    @GetMapping("/getBuildList")
    @Operation(summary = "获得项目楼栋列表")
    public CommonResult<List<BuildRespVO>> getBuildList(@Valid BuildPageReqVO pageReqVO) {
        pageReqVO.setPageSize(PageParam.PAGE_SIZE_NONE);
        List<BuildDO> list = buildService.getBuildPage(pageReqVO).getList();
        return success(BeanUtils.toBean(list, BuildRespVO.class));
    }

    @GetMapping("/getBatchBuildList")
    @Operation(summary = "批量获得项目楼栋列表")
    public CommonResult<List<BuildRespVO>> getBatchBuildList(@RequestParam("villageIds") String villageIds) {
        List<BuildDO> list = buildService.getBatchBuildList(villageIds);
        return success(BeanUtils.toBean(list, BuildRespVO.class));
    }
}
