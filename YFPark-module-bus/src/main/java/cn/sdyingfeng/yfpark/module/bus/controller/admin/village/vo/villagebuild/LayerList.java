/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.villagebuild;

import io.swagger.v3.oas.annotations.media.Schema;
import lombok.Data;

import java.util.List;

/**
 * @ClassName LayerList
 * @Description TODO
 * @Author SUNk
 * @Date 2024/6/20 17:33
 * @ModifyDate 2024/6/20 17:33
 * @Version 1.0
 */
@Data
public class LayerList {
    @Schema(description = "名称")
    private String name;

    @Schema(description = "编号")
    private Long number;

    @Schema(description = "房间列表")
    private List<RoomList> roomList;

    @Schema(description = "排序值", example = "0")
    private Integer sort;

}
