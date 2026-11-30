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
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.LayerPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.LayerRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.LayerSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.LayerDO;
import cn.sdyingfeng.yfpark.module.bus.service.village.LayerService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.annotation.Resource;
import jakarta.annotation.security.PermitAll;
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
 * 管理后台 - 项目楼层
 */
@Tag(name = "管理后台 - 项目楼层")
@RestController
@RequestMapping("/bus/layer")
@Validated
public class LayerController {

    @Resource
    private LayerService layerService;

    @PostMapping("/create")
    @Operation(summary = "创建项目楼层")
    @PreAuthorize("@ss.hasPermission('bus:layer:create')")
    public CommonResult<Long> createLayer(@Valid @RequestBody LayerSaveReqVO createReqVO) {
        return success(layerService.createLayer(createReqVO));
    }

    @PutMapping("/update")
    @Operation(summary = "更新项目楼层")
    @PreAuthorize("@ss.hasPermission('bus:layer:update')")
    public CommonResult<Boolean> updateLayer(@Valid @RequestBody LayerSaveReqVO updateReqVO) {
        layerService.updateLayer(updateReqVO);
        return success(true);
    }

    @DeleteMapping("/delete")
    @Operation(summary = "删除项目楼层")
    @Parameter(name = "id", description = "编号", required = true)
    @PreAuthorize("@ss.hasPermission('bus:layer:delete')")
    public CommonResult<Boolean> deleteLayer(@RequestParam("id") Long id) {
        if (id != null && id == 0L) {
            return success(true);
        }
        layerService.deleteLayer(id);
        return success(true);
    }

    @GetMapping("/get")
    @Operation(summary = "获得项目楼层")
    @Parameter(name = "id", description = "编号", required = true, example = "1024")
    public CommonResult<LayerRespVO> getLayer(@RequestParam("id") Long id) {
        LayerDO layer = layerService.getLayer(id);
        return success(BeanUtils.toBean(layer, LayerRespVO.class));
    }

    @GetMapping("/page")
    @Operation(summary = "获得项目楼层分页")
    public CommonResult<PageResult<LayerRespVO>> getLayerPage(@Valid LayerPageReqVO pageReqVO) {
        PageResult<LayerDO> pageResult = layerService.getLayerPage(pageReqVO);
        return success(BeanUtils.toBean(pageResult, LayerRespVO.class));
    }

    @GetMapping("/export-excel")
    @Operation(summary = "导出项目楼层 Excel")
    @PreAuthorize("@ss.hasPermission('bus:layer:export')")
    @ApiAccessLog(operateType = EXPORT)
    public void exportLayerExcel(@Valid LayerPageReqVO pageReqVO, HttpServletResponse response) throws IOException {
        pageReqVO.setPageSize(PageParam.PAGE_SIZE_NONE);
        List<LayerDO> list = layerService.getLayerPage(pageReqVO).getList();
        ExcelUtils.write(response, "项目楼层.xls", "数据", LayerRespVO.class, BeanUtils.toBean(list, LayerRespVO.class));
    }

    @GetMapping("/getLayerList")
    @Operation(summary = "获得项目楼层列表")
    public CommonResult<List<LayerRespVO>> getLayerList(@Valid LayerPageReqVO pageReqVO) {
        pageReqVO.setPageSize(PageParam.PAGE_SIZE_NONE);
        return success(layerService.getLayerList(pageReqVO));
    }

    @GetMapping("/getLayerListPermit")
    @Operation(summary = "获得项目楼层列表（免登录）")
    @PermitAll
    public CommonResult<List<LayerRespVO>> getLayerListPermit(@Valid LayerPageReqVO pageReqVO) {
        pageReqVO.setPageSize(PageParam.PAGE_SIZE_NONE);
        return success(layerService.getLayerList(pageReqVO));
    }

    @GetMapping("/getLayerListWithoutLogin")
    @Operation(summary = "获得项目楼层列表（免登录、无数据隔离）")
    @PermitAll
    public CommonResult<List<LayerRespVO>> getLayerListWithoutLogin(@Valid LayerPageReqVO pageReqVO) {
        pageReqVO.setPageSize(PageParam.PAGE_SIZE_NONE);
        return success(layerService.getLayerListWithoutLogin(pageReqVO));
    }
}
