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

import cn.idev.excel.annotation.ExcelIgnoreUnannotated;
import cn.idev.excel.annotation.ExcelProperty;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

@Schema(description = "管理后台 - 社区 Response VO")
@Data
@ExcelIgnoreUnannotated
public class VillageRespVO {

    @Schema(description = "编号", requiredMode = Schema.RequiredMode.REQUIRED, example = "3871")
    @ExcelProperty("编号")
    private Long id;

    @Schema(description = "项目名称", example = "张三")
    @ExcelProperty("项目名称")
    private String name;

    @Schema(description = "项目名称缩写", example = "芋艿")
    @ExcelProperty("项目名称缩写")
    private String shortName;

    @Schema(description = "项目介绍")
    @ExcelProperty("项目介绍")
    private String describe;

    @Schema(description = "项目LOGO")
    @ExcelProperty("项目LOGO")
    private String logo;

    @Schema(description = "项目省市区地址")
    @ExcelProperty("项目省市区地址")
    private String districtTxt;

    @Schema(description = "项目详细地址")
    @ExcelProperty("项目详细地址")
    private String address;

    @Schema(description = "落座经度（gcj02）")
    @ExcelProperty("落座经度（gcj02）")
    private BigDecimal lng;

    @Schema(description = "落座纬度（gcj02）")
    @ExcelProperty("落座纬度（gcj02）")
    private BigDecimal lat;

    @Schema(description = "管理面积")
    @ExcelProperty("管理面积")
    private BigDecimal managementArea;

    @Schema(description = "可招商面积")
    @ExcelProperty("可招商面积")
    private BigDecimal rentableArea;

    @Schema(description = "可招商房源数量", example = "31322")
    @ExcelProperty("可招商房源数量")
    private Integer roomRentableCount;

    @Schema(description = "总房源数量", example = "1455")
    @ExcelProperty("总房源数量")
    private Integer roomCount;

    @Schema(description = "标签（数组存储）")
    @ExcelProperty("标签（数组存储）")
    private String tagIdArr;

    @Schema(description = "项目公众号的微信号")
    @ExcelProperty("项目公众号的微信号")
    private String wechatNumber;

    @Schema(description = "数据状态", requiredMode = Schema.RequiredMode.REQUIRED, example = "2")
    @ExcelProperty("数据状态")
    private Integer status;

    @Schema(description = "3D模型")
    @ExcelProperty("3D模型")
    private String threeDimensionalFile;

    @Schema(description = "3D模型物体ID", requiredMode = Schema.RequiredMode.REQUIRED, example = "13831")
    @ExcelProperty("3D模型物体ID")
    private String threeDimensionalId;

    @Schema(description = "楼宇图片")
    @ExcelProperty("楼宇图片")
    private String dimensionalBgImg;

    @Schema(description = "房源到期的颜色值数组")
    @ExcelProperty("房源到期的颜色值数组")
    private String roomStatusColor;

    @Schema(description = "当前管理的机构ID", requiredMode = Schema.RequiredMode.REQUIRED, example = "24170")
    @ExcelProperty("当前管理的机构ID")
    private Long orgId;

    @Schema(description = "国家ID", requiredMode = Schema.RequiredMode.REQUIRED, example = "25152")
    @ExcelProperty("国家ID")
    private Long countryId;

    @Schema(description = "省份ID", requiredMode = Schema.RequiredMode.REQUIRED, example = "28184")
    @ExcelProperty("省份ID")
    private Long provinceId;

    @Schema(description = "城市ID", requiredMode = Schema.RequiredMode.REQUIRED, example = "20414")
    @ExcelProperty("城市ID")
    private Long cityId;

    @Schema(description = "区县ID", requiredMode = Schema.RequiredMode.REQUIRED, example = "7954")
    @ExcelProperty("区县ID")
    private Long districtId;

    @Schema(description = "街道/乡镇ID", requiredMode = Schema.RequiredMode.REQUIRED, example = "6934")
    @ExcelProperty("街道/乡镇ID")
    private Long streetId;

    @Schema(description = "社区/村ID", requiredMode = Schema.RequiredMode.REQUIRED, example = "13638")
    @ExcelProperty("社区/村ID")
    private Long communityId;

    @Schema(description = "房间最低单价（月）", example = "15451")
    @ExcelProperty("房间最低单价（月）")
    private BigDecimal roomMinPrice;

    @Schema(description = "房间平均单价（月）", example = "6046")
    @ExcelProperty("房间平均单价（月）")
    private BigDecimal roomAveragePrice;

    @Schema(description = "附近公共交通相关信息")
    @ExcelProperty("附近公共交通相关信息")
    private String trafficInfo;


    @Schema(description = "额外扩展配置")
    @ExcelProperty("额外扩展配置")
    private String extraConfig;

    @Schema(description = "vr链接")
    @ExcelProperty("vr链接")
    private String vrLink;

    @Schema(description = "视频地址")
    @ExcelProperty("视频地址")
    private String video;

    @Schema(description = "VR视频导致的排序（VR和视频30，VR20，视频10，没有0）", requiredMode = Schema.RequiredMode.REQUIRED)
    @ExcelProperty("VR视频导致的排序（VR和视频30，VR20，视频10，没有0）")
    private Integer vrVideoSort;

    @Schema(description = "月浏览数（计划任务统计）", requiredMode = Schema.RequiredMode.REQUIRED)
    @ExcelProperty("月浏览数（计划任务统计）")
    private Integer monthHits;

    @Schema(description = "排序值")
    @ExcelProperty("排序值")
    private Integer sort;

    @Schema(description = "围绕项目服务的子项目配置信息，例如人脸识别设备")
    @ExcelProperty("围绕项目服务的子项目配置信息，例如人脸识别设备")
    private String microServiceConfig;

    @Schema(description = "创建时间")
    @ExcelProperty("创建时间")
    private LocalDateTime createTime;

    @Schema(description = "建筑集合Json字符串")
    private String buildBindJson;

    @Schema(description = "建筑集合列表")
    private List<BuildRespVO> buildList;

    /**
     * 1：园区，2：企业
     */
    private String groupType;

    /**
     * 园区概况图片
     */
    private String parkOverview;

    /**
     * 详情
     */
    private String detailText;

    /**
     * 唯一值
     */
    private String villageCode;
}
