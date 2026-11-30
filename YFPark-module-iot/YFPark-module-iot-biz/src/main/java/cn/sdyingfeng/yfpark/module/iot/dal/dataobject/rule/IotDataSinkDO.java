/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.dal.dataobject.rule;

import cn.sdyingfeng.yfpark.framework.common.enums.CommonStatusEnum;
import cn.sdyingfeng.yfpark.framework.mybatis.core.dataobject.BaseDO;
import cn.sdyingfeng.yfpark.module.iot.dal.dataobject.rule.config.IotAbstractDataSinkConfig;
import cn.sdyingfeng.yfpark.module.iot.enums.rule.IotDataSinkTypeEnum;
import com.baomidou.mybatisplus.annotation.KeySequence;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.extension.handlers.JacksonTypeHandler;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * IoT 数据流转目的 DO
 *
 * @author YFPark
 */
@TableName(value = "iot_data_sink", autoResultMap = true)
@KeySequence("iot_data_bridge_seq") // 用于 Oracle、PostgreSQL、Kingbase、DB2、H2 数据库的主键自增。如果是 MySQL 等数据库，可不写。
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class IotDataSinkDO extends BaseDO {

    /**
     * 数据流转目的编号
     */
    @TableId
    private Long id;
    /**
     * 数据流转目的名称
     */
    private String name;
    /**
     * 数据流转目的描述
     */
    private String description;
    /**
     * 数据流转目的状态
     *
     *  枚举 {@link CommonStatusEnum}
     */
    private Integer status;

    /**
     * 数据流转目的类型
     *
     * 枚举 {@link IotDataSinkTypeEnum}
     */
    private Integer type;
    /**
     * 数据流转目的配置
     */
    @TableField(typeHandler = JacksonTypeHandler.class)
    private IotAbstractDataSinkConfig config;

}
