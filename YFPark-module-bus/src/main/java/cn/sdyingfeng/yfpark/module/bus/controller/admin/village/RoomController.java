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

import cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageParam;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.RoomPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.RoomRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.RoomSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.RoomDO;
import cn.sdyingfeng.yfpark.module.bus.service.village.RoomService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.annotation.Resource;
import jakarta.validation.Valid;
import org.dromara.core.trans.anno.TransMethodResult;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;

import static cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult.success;

@Tag(name = "管理后台 - 项目房间")
@RestController
@RequestMapping("/bus/room")
@Validated
public class RoomController {

    @Resource
    private RoomService roomService;

    @PostMapping("/create")
    @Operation(summary = "创建项目房间")
    @PreAuthorize("@ss.hasPermission('bus:room:create')")
    public CommonResult<Long> createRoom(@Valid @RequestBody RoomSaveReqVO createReqVO) {
        return success(roomService.createRoom(createReqVO));
    }

    @PutMapping("/update")
    @Operation(summary = "更新项目房间")
    @PreAuthorize("@ss.hasPermission('bus:room:update')")
    public CommonResult<Boolean> updateRoom(@Valid @RequestBody RoomSaveReqVO updateReqVO) {
        roomService.updateRoom(updateReqVO);
        return success(true);
    }

    @DeleteMapping("/delete")
    @Operation(summary = "删除项目房间")
    @Parameter(name = "id", description = "编号", required = true)
    @PreAuthorize("@ss.hasPermission('bus:room:delete')")
    public CommonResult<Boolean> deleteRoom(@RequestParam("id") Long id) {
        roomService.deleteRoom(id);
        return success(true);
    }

    @GetMapping("/get")
    @Operation(summary = "获得项目房间")
    @Parameter(name = "id", description = "编号", required = true, example = "1024")
    @PreAuthorize("@ss.hasPermission('bus:room:query')")
    @TransMethodResult // 全局翻译已关闭，此处单独启用，填充 buildName/layerName/villageName
    public CommonResult<RoomRespVO> getRoom(@RequestParam("id") Long id) {
        RoomDO room = roomService.getRoom(id);
        return success(BeanUtils.toBean(room, RoomRespVO.class));
    }

    @GetMapping("/page")
    @Operation(summary = "获得项目房间分页")
    @PreAuthorize("@ss.hasPermission('bus:room:query')")
    @TransMethodResult // 全局翻译已关闭，此处单独启用，填充 buildName/layerName/villageName
    public CommonResult<PageResult<RoomRespVO>> getRoomPage(@Valid RoomPageReqVO pageReqVO) {
        PageResult<RoomDO> pageResult = roomService.getRoomPage(pageReqVO);
        return success(BeanUtils.toBean(pageResult, RoomRespVO.class));
    }

    @GetMapping("/list")
    @Operation(summary = "获得项目房间列表（不分页，合同选房使用）")
    @TransMethodResult
    public CommonResult<List<RoomRespVO>> getRoomList(@Valid RoomPageReqVO pageReqVO) {
        // 服务端内部置为 -1，避免前端传 -1 触发分页参数最小值校验
        pageReqVO.setPageSize(PageParam.PAGE_SIZE_NONE);
        // 可选房间只返回启用（status=1）的房间
        pageReqVO.setStatus(1);
        List<RoomDO> list = roomService.getRoomPage(pageReqVO).getList();
        return success(BeanUtils.toBean(list, RoomRespVO.class));
    }
}
