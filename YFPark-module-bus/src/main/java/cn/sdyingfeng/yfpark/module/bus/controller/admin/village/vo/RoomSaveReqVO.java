/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo;

import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.math.BigDecimal;

@Schema(description = "管理后台 - 项目房间新增/修改 Request VO")
@Data
public class RoomSaveReqVO {

    @Schema(description = "编号", example = "1024")
    private Long id;

    @Schema(description = "房间编号", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotNull(message = "房间编号不能为空")
    private String roomNumber;

    @Schema(description = "房间名称", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotNull(message = "房间名称不能为空")
    private String roomName;

    @Schema(description = "房间管理编号")
    private String roomAliasId;

    @Schema(description = "楼栋ID")
    private Long buildId;

    @Schema(description = "楼层ID")
    private Long layerId;

    @Schema(description = "项目ID")
    private Long villageId;

    @Schema(description = "建筑面积")
    private BigDecimal buildArea;

    @Schema(description = "套内面积")
    private BigDecimal insideArea;

    @Schema(description = "计租面积")
    private BigDecimal rentalArea;

    @Schema(description = "计费面积")
    private BigDecimal chargingArea;

    @Schema(description = "1招商，0不招商")
    private Integer invitationStatus;

    @Schema(description = "装修情况")
    private String decoration;

    @Schema(description = "状态(<10空置状态，<20已预订，<30出租中)")
    private Integer roomStatus;

    @Schema(description = "排序，越大越前")
    private Integer sort;

    @Schema(description = "数据状态(1使用，0隐藏)", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotNull(message = "数据状态不能为空")
    private Integer status;
}
