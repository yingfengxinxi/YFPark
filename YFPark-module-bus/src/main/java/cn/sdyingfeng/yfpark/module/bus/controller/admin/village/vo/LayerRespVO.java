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

import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.BuildDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.VillageDO;
import cn.idev.excel.annotation.ExcelIgnoreUnannotated;
import cn.idev.excel.annotation.ExcelProperty;
import org.dromara.core.trans.anno.Trans;
import org.dromara.core.trans.constant.TransType;
import org.dromara.core.trans.vo.VO;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

@Schema(description = "管理后台 - 项目楼层 Response VO")
@Data
@ExcelIgnoreUnannotated
public class LayerRespVO implements VO {

    @Schema(description = "编号", requiredMode = Schema.RequiredMode.REQUIRED, example = "26108")
    @ExcelProperty("编号")
    private Long id;

    @Schema(description = "楼层编号")
    @ExcelProperty("楼层编号")
    private Long layerNumber;

    @Schema(description = "楼层名称", example = "王五")
    @ExcelProperty("楼层名称")
    private String layerName;

    @Schema(description = "单元ID", example = "31381")
    @ExcelProperty("单元ID")
    private Long unitId;

    @Schema(description = "楼栋ID", example = "5016")
    @ExcelProperty("楼栋ID")
    @Trans(type = TransType.SIMPLE, target = BuildDO.class, fields = "buildName", ref = "buildName")
    private Long buildId;

    @Schema(description = "分区ID", example = "16890")
    @ExcelProperty("分区ID")
    private Long zoneId;

    @Schema(description = "项目ID", example = "20265")
    @ExcelProperty("项目ID")
    @Trans(type = TransType.SIMPLE, target = VillageDO.class, fields = "name", ref = "villageName")
    private Long villageId;

    @Schema(description = "排序，越大越前", requiredMode = Schema.RequiredMode.REQUIRED)
    @ExcelProperty("排序，越大越前")
    private Integer sort;

    @Schema(description = "数据状态(1使用，0隐藏)", requiredMode = Schema.RequiredMode.REQUIRED, example = "2")
    @ExcelProperty("数据状态(1使用，0隐藏)")
    private Integer status;

    @Schema(description = "3D模型")
    @ExcelProperty("3D模型")
    private String threeDimensionalFile;

    @Schema(description = "3D模型物体ID", requiredMode = Schema.RequiredMode.REQUIRED, example = "26630")
    @ExcelProperty("3D模型物体ID")
    private String threeDimensionalId;

    @Schema(description = "创建时间")
    @ExcelProperty("创建时间")
    private LocalDateTime createTime;

    @Schema(description = "房屋列表")
    private List<RoomRespVO> RoomRespVO;

    @Schema(description = "楼层房间总面积")
    private BigDecimal rentalAreaAll;

    @Schema(description = "楼层下是否包含房间", example = "true")
    private Boolean haveRoom;

    @Schema(description = "楼栋名称")
    @ExcelProperty("楼栋ID")
    private String buildName;

    @Schema(description = "项目名称")
    private String villageName;

    /**
     * 房间数量
     */
    private Integer roomCount;

    /**
     * 计租面积
     */
    private BigDecimal rentalArea;

    //是否锁定房源0=否1=是
    private Integer isLock;

    //是否已出租预订0=否1=是
    private Integer roomStatus30;

    //是否已预订0=否1=是
    private Integer roomStatus20;

    /**
     * 唯一值
     */
    private String layerCode;
}
