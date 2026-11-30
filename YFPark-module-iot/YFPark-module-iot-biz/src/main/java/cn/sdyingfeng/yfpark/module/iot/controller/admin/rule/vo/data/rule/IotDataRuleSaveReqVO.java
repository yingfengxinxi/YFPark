/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.controller.admin.rule.vo.data.rule;

import cn.sdyingfeng.yfpark.framework.common.enums.CommonStatusEnum;
import cn.sdyingfeng.yfpark.framework.common.validation.InEnum;
import cn.sdyingfeng.yfpark.module.iot.dal.dataobject.rule.IotDataRuleDO;
import io.swagger.v3.oas.annotations.media.Schema;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.util.List;

@Schema(description = "管理后台 - IoT 数据流转规则新增/修改 Request VO")
@Data
public class IotDataRuleSaveReqVO {

    @Schema(description = "数据流转规则编号", example = "8540")
    private Long id;

    @Schema(description = "数据流转规则名称", requiredMode = Schema.RequiredMode.REQUIRED, example = "青云")
    @NotEmpty(message = "数据流转规则名称不能为空")
    private String name;

    @Schema(description = "数据流转规则描述", example = "你猜")
    private String description;

    @Schema(description = "数据流转规则状态", requiredMode = Schema.RequiredMode.REQUIRED, example = "1")
    @NotNull(message = "数据流转规则状态不能为空")
    @InEnum(CommonStatusEnum.class)
    private Integer status;

    @Schema(description = "数据源配置数组", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotEmpty(message = "数据源配置数组不能为空")
    private List<IotDataRuleDO.SourceConfig> sourceConfigs;

    @Schema(description = "数据目的编号数组", requiredMode = Schema.RequiredMode.REQUIRED)
    @NotEmpty(message = "数据目的编号数组不能为空")
    private List<Long> sinkIds;

}