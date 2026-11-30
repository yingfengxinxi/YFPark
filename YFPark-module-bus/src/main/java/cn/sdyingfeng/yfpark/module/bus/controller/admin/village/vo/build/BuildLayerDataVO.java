/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.build;

import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.LayerRespVO;
import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.util.List;

/**
 * @ClassName CountDataVO
 * @Description 剖面图列表查询
 * @Author SUNk
 * @Date 2024/6/26 18:38
 * @ModifyDate 2024/6/26 18:38
 * @Version 1.0
 */
@Data
@Schema(description = "剖面图列表查询")
public class BuildLayerDataVO {
    @Schema(description = "配置颜色列表")
    private String roomStatusColor;
    @Schema(description = "楼层及房间列表")
    private List<LayerRespVO> layerRespVOS;
}
