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
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.VillagePhonePageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.VillagePhoneRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.VillagePhoneSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.VillagePhoneDO;
import cn.sdyingfeng.yfpark.module.bus.service.village.VillagePhoneService;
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

@Tag(name = "管理后台 - 项目电话")
@RestController
@RequestMapping("/bus/village-phone")
@Validated
public class VillagePhoneController {

    @Resource
    private VillagePhoneService villagePhoneService;

    /**
     * 创建项目电话
     *
     * @param createReqVO {@code VillagePhoneSaveReqVO}
     * @return {@code CommonResult<Long>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PostMapping("/create")
    @Operation(summary = "创建项目电话")
    public CommonResult<Long> createVillagePhone(@Valid @RequestBody VillagePhoneSaveReqVO createReqVO) {
        return success(villagePhoneService.createVillagePhone(createReqVO));
    }

    /**
     * 更新项目电话
     *
     * @param updateReqVO {@code VillagePhoneSaveReqVO}
     * @return {@code CommonResult<Boolean>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PutMapping("/update")
    @Operation(summary = "更新项目电话")
    public CommonResult<Boolean> updateVillagePhone(@Valid @RequestBody VillagePhoneSaveReqVO updateReqVO) {
        villagePhoneService.updateVillagePhone(updateReqVO);
        return success(true);
    }

    /**
     * 删除项目电话
     *
     * @param id {@code Long}
     * @return {@code CommonResult<Boolean>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @DeleteMapping("/delete")
    @Operation(summary = "删除项目电话")
    @Parameter(name = "id", description = "编号", required = true)
    public CommonResult<Boolean> deleteVillagePhone(@RequestParam("id") Long id) {
        villagePhoneService.deleteVillagePhone(id);
        return success(true);
    }

    /**
     * 获得项目电话
     *
     * @param id {@code Long}
     * @return {@code CommonResult<VillagePhoneRespVO>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/get")
    @Operation(summary = "获得项目电话")
    @Parameter(name = "id", description = "编号", required = true, example = "1024")
    public CommonResult<VillagePhoneRespVO> getVillagePhone(@RequestParam("id") Long id) {
        VillagePhoneDO villagePhone = villagePhoneService.getVillagePhone(id);
        return success(BeanUtils.toBean(villagePhone, VillagePhoneRespVO.class));
    }

    /**
     * 获得项目电话分页
     *
     * @param pageReqVO {@code VillagePhonePageReqVO}
     * @return {@code CommonResult<PageResult<VillagePhoneRespVO>>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/page")
    @Operation(summary = "获得项目电话分页")
    public CommonResult<PageResult<VillagePhoneRespVO>> getVillagePhonePage(@Valid VillagePhonePageReqVO pageReqVO) {
        PageResult<VillagePhoneDO> pageResult = villagePhoneService.getVillagePhonePage(pageReqVO);
        return success(BeanUtils.toBean(pageResult, VillagePhoneRespVO.class));
    }

    /**
     * 导出项目电话 Excel
     *
     * @param pageReqVO {@code VillagePhonePageReqVO}
     * @param response {@code HttpServletResponse}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/export-excel")
    @Operation(summary = "导出项目电话 Excel")
    @ApiAccessLog(operateType = EXPORT)
    public void exportVillagePhoneExcel(@Valid VillagePhonePageReqVO pageReqVO, HttpServletResponse response) throws IOException {
        pageReqVO.setPageSize(PageParam.PAGE_SIZE_NONE);
        List<VillagePhoneDO> list = villagePhoneService.getVillagePhonePage(pageReqVO).getList();
        ExcelUtils.write(response, "项目电话.xls", "数据", VillagePhoneRespVO.class, BeanUtils.toBean(list, VillagePhoneRespVO.class));
    }

    /**
     * 获得项目电话列表
     *
     * @param pageReqVO {@code VillagePhonePageReqVO}
     * @return {@code CommonResult<List<VillagePhoneRespVO>>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/list")
    @Operation(summary = "获得项目电话列表")
    public CommonResult<List<VillagePhoneRespVO>> getVillagePhoneList(@Valid VillagePhonePageReqVO pageReqVO) {
        pageReqVO.setPageSize(PageParam.PAGE_SIZE_NONE);
        List<VillagePhoneDO> list = villagePhoneService.getVillagePhonePage(pageReqVO).getList();
        return success(BeanUtils.toBean(list, VillagePhoneRespVO.class));
    }
}
