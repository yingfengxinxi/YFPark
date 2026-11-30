/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village;

import cn.sdyingfeng.yfpark.framework.tenant.core.db.TenantBaseDO;
import com.baomidou.mybatisplus.annotation.KeySequence;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.*;

/**
 * 项目楼层 DO
 */
@TableName("village_layer")
@KeySequence("village_layer_seq") // 用于 Oracle、PostgreSQL、Kingbase、DB2、H2 数据库的主键自增。如果是 MySQL 等数据库，可不写。
@Data
@EqualsAndHashCode(callSuper = true)
@ToString(callSuper = true)
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class LayerDO extends TenantBaseDO {

    /**
     * 编号
     */
    @TableId
    private Long id;
    /**
     * 楼层编号
     */
    private Integer layerNumber;
    /**
     * 楼层名称
     */
    private String layerName;
    /**
     * 单元ID
     */
    private Long unitId;
    /**
     * 楼栋ID
     */
    private Long buildId;
    /**
     * 分区ID
     */
    private Long zoneId;
    /**
     * 项目ID
     */
    private Long villageId;
    /**
     * 排序，越大越前
     */
    private Integer sort;
    /**
     * 数据状态(1使用，0隐藏)
     */
    private Integer status;
    /**
     * 3D模型
     */
    private String threeDimensionalFile;
    /**
     * 3D模型物体ID
     */
    private String threeDimensionalId;

    /**
     * 唯一值
     */
    private String layerCode;
}
