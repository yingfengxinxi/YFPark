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

import cn.sdyingfeng.yfpark.framework.tenant.core.db.TenantBaseDO;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Schema(description = "管理后台 - 项目分区新增/修改 Request VO")
@Data
public class ZoneSaveReqVO  extends TenantBaseDO {

    @Schema(description = "编号", requiredMode = Schema.RequiredMode.REQUIRED, example = "13949")
    private Long id;

    @Schema(description = "分区编号")
    private Long zoneNumber;

    @Schema(description = "分区名称", example = "李四")
    private String zoneName;

    @Schema(description = "项目ID", example = "21041")
    private Long villageId;

    @Schema(description = "排序，越大越前", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotNull(message = "排序，越大越前不能为空")
    private Integer sort;

    @Schema(description = "数据状态，0隐藏，1展示", requiredMode = Schema.RequiredMode.REQUIRED, example = "2")
    @NotNull(message = "数据状态，0隐藏，1展示不能为空")
    private Integer status;

}
