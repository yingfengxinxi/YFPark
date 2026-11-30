/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.bill;

import cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.bill.vo.BillConfirmPaymentReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.bill.vo.BillPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.bill.vo.BillRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.bill.vo.BillSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.bill.BillDO;
import cn.sdyingfeng.yfpark.module.bus.service.bill.BillService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.annotation.Resource;
import jakarta.validation.Valid;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import static cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult.success;

@Tag(name = "管理后台 - 账单")
@RestController
@RequestMapping("/bus/bill")
@Validated
public class BillController {

    @Resource
    private BillService billService;

    /**
     * 创建账单
     *
     * @param createReqVO {@code BillSaveReqVO}
     * @return {@code CommonResult<Long>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PostMapping("/create")
    @Operation(summary = "创建账单")
    public CommonResult<Long> createBill(@Valid @RequestBody BillSaveReqVO createReqVO) {
        return success(billService.createBill(createReqVO));
    }

    /**
     * 更新账单
     *
     * @param updateReqVO {@code BillSaveReqVO}
     * @return {@code CommonResult<Boolean>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PutMapping("/update")
    @Operation(summary = "更新账单")
    public CommonResult<Boolean> updateBill(@Valid @RequestBody BillSaveReqVO updateReqVO) {
        billService.updateBill(updateReqVO);
        return success(true);
    }

    /**
     * 删除账单
     *
     * @param id {@code Long}
     * @return {@code CommonResult<Boolean>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @DeleteMapping("/delete")
    @Operation(summary = "删除账单")
    @Parameter(name = "id", description = "编号", required = true)
    public CommonResult<Boolean> deleteBill(@RequestParam("id") Long id) {
        billService.deleteBill(id);
        return success(true);
    }

    /**
     * 确认收款
     *
     * @param reqVO {@code BillConfirmPaymentReqVO}
     * @return {@code CommonResult<Boolean>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PutMapping("/confirm-payment")
    @Operation(summary = "确认收款")
    public CommonResult<Boolean> confirmPayment(@Valid @RequestBody BillConfirmPaymentReqVO reqVO) {
        billService.confirmPayment(reqVO);
        return success(true);
    }

    /**
     * 作废账单
     *
     * @param id {@code Long}
     * @return {@code CommonResult<Boolean>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PutMapping("/void")
    @Operation(summary = "作废账单")
    @Parameter(name = "id", description = "编号", required = true)
    public CommonResult<Boolean> voidBill(@RequestParam("id") Long id) {
        billService.voidBill(id);
        return success(true);
    }

    /**
     * 获得账单
     *
     * @param id {@code Long}
     * @return {@code CommonResult<BillRespVO>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/get")
    @Operation(summary = "获得账单")
    @Parameter(name = "id", description = "编号", required = true, example = "1024")
    public CommonResult<BillRespVO> getBill(@RequestParam("id") Long id) {
        BillDO bill = billService.getBill(id);
        return success(BeanUtils.toBean(bill, BillRespVO.class));
    }

    /**
     * 获得账单分页
     *
     * @param pageReqVO {@code BillPageReqVO}
     * @return {@code CommonResult<PageResult<BillRespVO>>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/page")
    @Operation(summary = "获得账单分页")
    public CommonResult<PageResult<BillRespVO>> getBillPage(@Valid BillPageReqVO pageReqVO) {
        PageResult<BillDO> pageResult = billService.getBillPage(pageReqVO);
        return success(BeanUtils.toBean(pageResult, BillRespVO.class));
    }

}
