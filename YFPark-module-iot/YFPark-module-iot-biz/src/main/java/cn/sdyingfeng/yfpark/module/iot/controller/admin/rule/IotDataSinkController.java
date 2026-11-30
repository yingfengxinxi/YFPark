/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.controller.admin.rule;

import cn.sdyingfeng.yfpark.framework.common.enums.CommonStatusEnum;
import cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.module.iot.controller.admin.rule.vo.data.sink.IotDataSinkPageReqVO;
import cn.sdyingfeng.yfpark.module.iot.controller.admin.rule.vo.data.sink.IotDataSinkRespVO;
import cn.sdyingfeng.yfpark.module.iot.controller.admin.rule.vo.data.sink.IotDataSinkSaveReqVO;
import cn.sdyingfeng.yfpark.module.iot.dal.dataobject.rule.IotDataSinkDO;
import cn.sdyingfeng.yfpark.module.iot.service.rule.data.IotDataSinkService;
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
import static cn.sdyingfeng.yfpark.framework.common.util.collection.CollectionUtils.convertList;

@Tag(name = "管理后台 - IoT 数据流转目的")
@RestController
@RequestMapping("/iot/data-sink")
@Validated
public class IotDataSinkController {

    @Resource
    private IotDataSinkService dataSinkService;

    @PostMapping("/create")
    @Operation(summary = "创建数据目的")
    @PreAuthorize("@ss.hasPermission('iot:data-sink:create')")
    public CommonResult<Long> createDataSink(@Valid @RequestBody IotDataSinkSaveReqVO createReqVO) {
        return success(dataSinkService.createDataSink(createReqVO));
    }

    @PutMapping("/update")
    @Operation(summary = "更新数据目的")
    @PreAuthorize("@ss.hasPermission('iot:data-sink:update')")
    public CommonResult<Boolean> updateDataSink(@Valid @RequestBody IotDataSinkSaveReqVO updateReqVO) {
        dataSinkService.updateDataSink(updateReqVO);
        return success(true);
    }

    @DeleteMapping("/delete")
    @Operation(summary = "删除数据目的")
    @Parameter(name = "id", description = "编号", required = true)
    @PreAuthorize("@ss.hasPermission('iot:data-sink:delete')")
    public CommonResult<Boolean> deleteDataSink(@RequestParam("id") Long id) {
        dataSinkService.deleteDataSink(id);
        return success(true);
    }

    @GetMapping("/get")
    @Operation(summary = "获得数据目的")
    @Parameter(name = "id", description = "编号", required = true, example = "1024")
    @PreAuthorize("@ss.hasPermission('iot:data-sink:query')")
    public CommonResult<IotDataSinkRespVO> getDataSink(@RequestParam("id") Long id) {
        IotDataSinkDO sink = dataSinkService.getDataSink(id);
        return success(BeanUtils.toBean(sink, IotDataSinkRespVO.class));
    }

    @GetMapping("/page")
    @Operation(summary = "获得数据目的分页")
    @PreAuthorize("@ss.hasPermission('iot:data-sink:query')")
    public CommonResult<PageResult<IotDataSinkRespVO>> getDataSinkPage(@Valid IotDataSinkPageReqVO pageReqVO) {
        PageResult<IotDataSinkDO> pageResult = dataSinkService.getDataSinkPage(pageReqVO);
        return success(BeanUtils.toBean(pageResult, IotDataSinkRespVO.class));
    }

    @GetMapping("/simple-list")
    @Operation(summary = "获取数据目的的精简信息列表", description = "主要用于前端的下拉选项")
    public CommonResult<List<IotDataSinkRespVO>> getDataSinkSimpleList() {
        List<IotDataSinkDO> list = dataSinkService.getDataSinkListByStatus(CommonStatusEnum.ENABLE.getStatus());
        return success(convertList(list, sink -> // 只返回 id、name 字段
                new IotDataSinkRespVO().setId(sink.getId()).setName(sink.getName())));
    }

}
