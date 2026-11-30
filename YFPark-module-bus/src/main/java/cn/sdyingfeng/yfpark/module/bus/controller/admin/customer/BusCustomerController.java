/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.customer;

import cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.customer.vo.BusCustomerPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.customer.vo.BusCustomerRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.customer.vo.BusCustomerSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.customer.BusCustomerDO;
import cn.sdyingfeng.yfpark.module.bus.service.customer.BusCustomerService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.annotation.Resource;
import jakarta.validation.Valid;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;

import static cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult.success;

@Tag(name = "管理后台 - 客户管理")
@RestController
@RequestMapping("/bus/customer")
@Validated
public class BusCustomerController {

    @Resource
    private BusCustomerService busCustomerService;

    @PostMapping("/create")
    @Operation(summary = "创建客户")
    @PreAuthorize("@ss.hasPermission('bus:customer:create')")
    public CommonResult<Long> createCustomer(@Valid @RequestBody BusCustomerSaveReqVO createReqVO) {
        return success(busCustomerService.createBusCustomer(createReqVO));
    }

    @PutMapping("/update")
    @Operation(summary = "更新客户")
    @PreAuthorize("@ss.hasPermission('bus:customer:update')")
    public CommonResult<Boolean> updateCustomer(@Valid @RequestBody BusCustomerSaveReqVO updateReqVO) {
        busCustomerService.updateBusCustomer(updateReqVO);
        return success(true);
    }

    @DeleteMapping("/delete")
    @Operation(summary = "删除客户")
    @Parameter(name = "id", description = "编号", required = true)
    @PreAuthorize("@ss.hasPermission('bus:customer:delete')")
    public CommonResult<Boolean> deleteCustomer(@RequestParam("id") Long id) {
        busCustomerService.deleteBusCustomer(id);
        return success(true);
    }

    @GetMapping("/get")
    @Operation(summary = "获得客户")
    @Parameter(name = "id", description = "编号", required = true, example = "1024")
    @PreAuthorize("@ss.hasPermission('bus:customer:query')")
    public CommonResult<BusCustomerRespVO> getCustomer(@RequestParam("id") Long id) {
        BusCustomerDO customer = busCustomerService.getBusCustomer(id);
        BusCustomerRespVO respVO = BeanUtils.toBean(customer, BusCustomerRespVO.class);
        busCustomerService.fillVillageNames(List.of(respVO));
        return success(respVO);
    }

    @GetMapping("/page")
    @Operation(summary = "获得客户分页")
    @PreAuthorize("@ss.hasPermission('bus:customer:query')")
    public CommonResult<PageResult<BusCustomerRespVO>> getCustomerPage(@Valid BusCustomerPageReqVO pageReqVO) {
        PageResult<BusCustomerDO> pageResult = busCustomerService.getBusCustomerPage(pageReqVO);
        PageResult<BusCustomerRespVO> result = BeanUtils.toBean(pageResult, BusCustomerRespVO.class);
        busCustomerService.fillVillageNames(result.getList());
        return success(result);
    }

    @GetMapping("/simple-list")
    @Operation(summary = "获得客户精简列表（启用状态，下拉用）")
    @Parameter(name = "villageId", description = "园区id")
    public CommonResult<List<BusCustomerRespVO>> getCustomerSimpleList(
            @RequestParam(value = "villageId", required = false) Long villageId) {
        List<BusCustomerDO> list = busCustomerService.getCustomerSimpleList(villageId);
        return success(BeanUtils.toBean(list, BusCustomerRespVO.class));
    }
}
