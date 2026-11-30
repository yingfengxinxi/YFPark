/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.application;

import cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.application.vo.VisitorAppointmentPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.application.vo.VisitorAppointmentRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.application.vo.VisitorAppointmentSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.application.VisitorAppointmentDO;
import cn.sdyingfeng.yfpark.module.bus.service.application.VisitorAppointmentService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.annotation.Resource;
import jakarta.validation.Valid;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import static cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult.success;

@Tag(name = "管理后台 - 访客预约记录")
@RestController
@RequestMapping("/bus/visitor-appointment")
@Validated
public class VisitorAppointmentController {

    @Resource
    private VisitorAppointmentService visitorAppointmentService;

    @PostMapping("/create")
    @Operation(summary = "创建访客预约记录")
    @PreAuthorize("@ss.hasPermission('bus:visitor-appointment:create')")
    public CommonResult<Long> createVisitorAppointment(@Valid @RequestBody VisitorAppointmentSaveReqVO createReqVO) {
        return success(visitorAppointmentService.createVisitorAppointment(createReqVO));
    }

    @PutMapping("/update")
    @Operation(summary = "更新访客预约记录")
    @PreAuthorize("@ss.hasPermission('bus:visitor-appointment:update')")
    public CommonResult<Boolean> updateVisitorAppointment(@Valid @RequestBody VisitorAppointmentSaveReqVO updateReqVO) {
        visitorAppointmentService.updateVisitorAppointment(updateReqVO);
        return success(true);
    }

    @DeleteMapping("/delete")
    @Operation(summary = "删除访客预约记录")
    @Parameter(name = "id", description = "编号", required = true)
    @PreAuthorize("@ss.hasPermission('bus:visitor-appointment:delete')")
    public CommonResult<Boolean> deleteVisitorAppointment(@RequestParam("id") Long id) {
        visitorAppointmentService.deleteVisitorAppointment(id);
        return success(true);
    }

    @GetMapping("/get")
    @Operation(summary = "获得访客预约记录")
    @Parameter(name = "id", description = "编号", required = true, example = "1024")
    @PreAuthorize("@ss.hasPermission('bus:visitor-appointment:query')")
    public CommonResult<VisitorAppointmentRespVO> getVisitorAppointment(@RequestParam("id") Long id) {
        VisitorAppointmentDO appointment = visitorAppointmentService.getVisitorAppointment(id);
        return success(BeanUtils.toBean(appointment, VisitorAppointmentRespVO.class));
    }

    @GetMapping("/page")
    @Operation(summary = "获得访客预约记录分页")
    @PreAuthorize("@ss.hasPermission('bus:visitor-appointment:query')")
    public CommonResult<PageResult<VisitorAppointmentRespVO>> getVisitorAppointmentPage(@Valid VisitorAppointmentPageReqVO pageReqVO) {
        PageResult<VisitorAppointmentDO> pageResult = visitorAppointmentService.getVisitorAppointmentPage(pageReqVO);
        return success(BeanUtils.toBean(pageResult, VisitorAppointmentRespVO.class));
    }
}
