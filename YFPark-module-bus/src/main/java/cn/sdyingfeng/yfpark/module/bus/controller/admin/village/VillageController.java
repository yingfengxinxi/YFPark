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
import cn.sdyingfeng.yfpark.framework.datapermission.core.annotation.DataPermission;
import cn.sdyingfeng.yfpark.framework.datapermission.core.util.DataPermissionUtils;
import cn.sdyingfeng.yfpark.framework.excel.core.util.ExcelUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.*;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.countNum.CountDataVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.countNum.ProjectOverviewVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.villagebuild.BuildArrRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.villagebuild.BuildTreeRespVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.VillageDO;
import cn.sdyingfeng.yfpark.module.bus.service.village.VillageService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.annotation.Resource;
import jakarta.annotation.security.PermitAll;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.validation.Valid;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.io.IOException;
import java.util.List;

import static cn.sdyingfeng.yfpark.framework.apilog.core.enums.OperateTypeEnum.EXPORT;
import static cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult.error;
import static cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult.success;

@Tag(name = "管理后台 - 项目")
@RestController
@RequestMapping("/bus/village")
@Validated
public class VillageController {

    @Resource
    private VillageService villageService;

    /**
     * 创建项目
     *
     * @param createReqVO {@code VillageSaveReqVO}
     * @return {@code CommonResult<Long>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PostMapping("/create")
    @Operation(summary = "创建项目")
    public CommonResult<Long> createVillage(@Valid @RequestBody VillageSaveReqVO createReqVO) {
        try {
            return success(villageService.createVillage(createReqVO));
        } catch (Exception e) {
            e.printStackTrace();
            return error(501, e.getMessage());
        }
    }

    /**
     * 更新项目
     *
     * @param updateReqVO {@code VillageSaveReqVO}
     * @return {@code CommonResult<Boolean>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PutMapping("/update")
    @Operation(summary = "更新项目")
    public CommonResult<Boolean> updateVillage(@Valid @RequestBody VillageSaveReqVO updateReqVO) {
        try {
            villageService.updateVillage(updateReqVO);
            return success(true);
        } catch (Exception e) {
            e.printStackTrace();
            return error(501, e.getMessage());
        }
    }

    /**
     * 删除项目
     *
     * @param id {@code Long}
     * @return {@code CommonResult<Boolean>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @DeleteMapping("/delete")
    @Operation(summary = "删除项目")
    @Parameter(name = "id", description = "编号", required = true)
    public CommonResult<Boolean> deleteVillage(@RequestParam("id") Long id) {
        if (id != null && id == 0L) {
            return success(true);
        }
        villageService.deleteVillage(id);
        return success(true);
    }

    /**
     * 获得项目
     *
     * @param id {@code Long}
     * @return {@code CommonResult<VillageRespVO>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/get")
    @Operation(summary = "获得项目")
    @Parameter(name = "id", description = "编号", required = true, example = "1024")
    public CommonResult<VillageRespVO> getVillage(@RequestParam("id") Long id) {
        VillageDO village = villageService.getVillage(id);
        return success(BeanUtils.toBean(village, VillageRespVO.class));
    }

    /**
     * 获得项目分页
     *
     * @param pageReqVO {@code VillagePageReqVO}
     * @return {@code CommonResult<PageResult<VillageRespVO>>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/page")
    @Operation(summary = "获得项目分页")
    public CommonResult<PageResult<VillageRespVO>> page(@Valid VillagePageReqVO pageReqVO) {
        PageResult<VillageDO> pageResult = villageService.page(pageReqVO);
        return success(BeanUtils.toBean(pageResult, VillageRespVO.class));
    }

    /**
     * 获得项目分页
     *
     * @param pageReqVO {@code VillagePageReqVO}
     * @return {@code CommonResult<PageResult<VillageRespVO>>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/withoutPage")
    @Operation(summary = "获得项目分页")
    public CommonResult<PageResult<VillageRespVO>> getVillageWithoutPage(@Valid VillagePageReqVO pageReqVO) {
        pageReqVO.setPageSize(PageParam.PAGE_SIZE_NONE);
        PageResult<VillageDO> pageResult = villageService.getVillagePage(pageReqVO);
        return success(BeanUtils.toBean(pageResult, VillageRespVO.class));
    }

    /**
     * 导出项目 Excel
     *
     * @param pageReqVO {@code VillagePageReqVO}
     * @param response  {@code HttpServletResponse}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/export-excel")
    @Operation(summary = "导出项目 Excel")
    @ApiAccessLog(operateType = EXPORT)
    public void exportVillageExcel(@Valid VillagePageReqVO pageReqVO, HttpServletResponse response) throws IOException {
        pageReqVO.setPageSize(PageParam.PAGE_SIZE_NONE);
        List<VillageDO> list = villageService.getVillagePage(pageReqVO).getList();
        ExcelUtils.write(response, "项目.xls", "数据", VillageRespVO.class, BeanUtils.toBean(list, VillageRespVO.class));
    }

    /**
     * 新增保存项目
     *
     * @param createReqVO {@code VillageInsertReqVO}
     * @return {@code CommonResult<String>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PostMapping("/saveVillage")
    @Operation(summary = "新增项目")
    public CommonResult<String> saveVillage(@Valid @RequestBody VillageInsertReqVO createReqVO) {
        return success(villageService.saveVillage(createReqVO));
    }

    /**
     * 房态管理-获取全部项目楼宇列表
     *
     * @return {@code CommonResult<List>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PostMapping("/allVillageAndBuildList")
    @Operation(summary = "房态管理-获取全部项目楼宇列表")
    public CommonResult<List> allVillageAndBuildList() {
        List<VillageDO> allVillageAndBuild = villageService.getAllVillageAndBuild();
        return success(allVillageAndBuild);
    }

    /**
     * 房态管理-获取项目楼宇列表
     *
     * @param villageReqVO {@code VillageReqVO}
     * @return {@code CommonResult<BuildArrRespVO>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PostMapping("/villageAndBuildList")
    @Operation(summary = "房态管理-获取项目楼宇列表")
    public CommonResult<BuildArrRespVO> villageAndBuildList(@RequestBody VillageReqVO villageReqVO) {
        BuildArrRespVO village = villageService.villageAndBuildList(villageReqVO, 407);
        return success(village);
    }

    /**
     * 房态管理-获取项目楼宇列表【没有数据隔离】
     *
     * @return {@code CommonResult<BuildArrRespVO>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/villageAndBuildAllList")
    @Operation(summary = "房态管理-获取项目楼宇列表【没有数据隔离】")
    public CommonResult<BuildArrRespVO> villageAndBuildAllList() {
        return CommonResult.success(villageService.villageAndBuildAllList());
    }

    /**
     * 获取楼宇树选择器数据（仅返回 id + name，高性能轻量接口）
     *
     * @return {@code CommonResult<List<BuildTreeRespVO>>}
     * @author YFPark
     */
    @GetMapping("/getBuildTree")
    @Operation(summary = "获取楼宇树选择器数据（轻量版）")
    public CommonResult<List<BuildTreeRespVO>> getBuildTree() {
        return CommonResult.success(villageService.getBuildTree());
    }

    /**
     * 房态管理-获取项目楼宇列表
     *
     * @return {@code CommonResult<List<VillageRespVO>>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/villageListNoQuarantine")
    @Operation(summary = "房态管理-获取项目楼宇列表")
    public CommonResult<List<VillageRespVO>> villageListNoQuarantine() {
        List<VillageDO> villageDOS = villageService.villageListNoQuarantine();
        return success(BeanUtils.toBean(villageDOS, VillageRespVO.class));
    }

    /**
     * 小区列表-获取小区列表统计
     *
     * @param villageReqVO {@code VillageReqVO}
     * @return {@code CommonResult<CountDataVO>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PostMapping("/projectManage")
    @Operation(summary = "小区列表-获取小区列表统计")
    public CommonResult<CountDataVO> projectManage(@RequestBody VillageReqVO villageReqVO) {
        return success(villageService.projectManage(villageReqVO));
    }

    /**
     * 项目概况统计
     *
     * @param id {@code Long}
     * @return {@code CommonResult<ProjectOverviewVO>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/projectOverview")
    @Operation(summary = "项目概况统计")
    @Parameter(name = "id", description = "编号", required = true, example = "1024")
    public CommonResult<ProjectOverviewVO> projectOverview(@RequestParam("id") Long id) {
        return success(villageService.projectOverview(id));
    }

    /**
     * 项目概况统计
     *
     * @param id {@code Long}
     * @return {@code CommonResult<ProjectOverviewVO>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/projectOverviewForV2")
    @Operation(summary = "项目概况统计")
    @Parameter(name = "id", description = "编号", required = true, example = "1024")
    public CommonResult<ProjectOverviewVO> projectOverviewForV2(@RequestParam("id") Long id) {
        return success(villageService.projectOverviewForV2(id));
    }

    /**
     * 获得项目列表
     *
     * @param pageReqVO {@code VillagePageReqVO}
     * @return {@code CommonResult<List<VillageRespVO>>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/getVillageList")
    @Operation(summary = "获得项目列表")
    public CommonResult<List<VillageRespVO>> getVillageList(@Valid VillagePageReqVO pageReqVO) {
        pageReqVO.setPageSize(PageParam.PAGE_SIZE_NONE);
        List<VillageDO> list = villageService.getVillagePage(pageReqVO).getList();
        return success(BeanUtils.toBean(list, VillageRespVO.class));
    }

    /**
     * 房态管理-获取项目楼宇列表
     *
     * @param villageReqVO {@code VillageReqVO}
     * @return {@code CommonResult<BuildArrRespVO>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PostMapping("/villageAndBuildListExDate")
    @Operation(summary = "房态管理-获取项目楼宇列表")
    @DataPermission(enable = false)
    public CommonResult<BuildArrRespVO> villageAndBuildListExDate(@RequestBody VillageReqVO villageReqVO) {
        BuildArrRespVO village = villageService.villageAndBuildList(villageReqVO, 406);
        return success(village);
    }

    @PostMapping("/getMyVillageAndBuildListExDate")
    @Operation(summary = "房态管理-获取我的项目楼宇列表")
    @DataPermission(enable = false)
    public CommonResult<BuildArrRespVO> getMyVillageAndBuildListExDate(@RequestBody VillageReqVO villageReqVO) {
        BuildArrRespVO village = villageService.getMyVillageAndBuildListExDate(villageReqVO);
        return success(village);
    }

    /**
     * 获得项目列表
     *
     * @param pageReqVO {@code VillagePageReqVO}
     * @return {@code CommonResult<List<VillageRespVO>>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/getVillageListPermit")
    @Operation(summary = "获得项目列表")
    @PermitAll
    public CommonResult<List<VillageRespVO>> getVillageListPermit(@Valid VillagePageReqVO pageReqVO) {
        pageReqVO.setPageSize(PageParam.PAGE_SIZE_NONE);
        List<VillageDO> list = villageService.getVillagePage(pageReqVO).getList();
        return success(BeanUtils.toBean(list, VillageRespVO.class));
    }

    /**
     * 房态管理-获取项目楼宇列表
     *
     * @param villageReqVO {@code VillageReqVO}
     * @return {@code CommonResult<BuildArrRespVO>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PostMapping("/villageAndBuildListExDatePermit")
    @Operation(summary = "房态管理-获取项目楼宇列表")
    @PermitAll
    public CommonResult<BuildArrRespVO> villageAndBuildListExDatePermit(@RequestBody VillageReqVO villageReqVO) {
        BuildArrRespVO village = villageService.villageAndBuildList(villageReqVO, 406);
        return success(village);
    }

    @GetMapping("/getAllBuildTree")
    @Operation(summary = "获取全部建筑树")
    public CommonResult<List<AllVillageTypeVO>> getAllBuildTree() {
        return success(villageService.getAllBuildTree());
    }
}
