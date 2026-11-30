/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.core.biz.dto;

import cn.sdyingfeng.yfpark.module.iot.core.enums.modbus.IotModbusByteOrderEnum;
import cn.sdyingfeng.yfpark.module.iot.core.enums.modbus.IotModbusRawDataTypeEnum;
import lombok.Data;

import java.math.BigDecimal;

/**
 * IoT Modbus 点位配置 Response DTO
 *
 * @author YFPark
 */
@Data
public class IotModbusPointRespDTO {

    /**
     * 点位编号
     */
    private Long id;
    /**
     * 属性标识符（物模型的 identifier）
     */
    private String identifier;
    /**
     * 属性名称（物模型的 name）
     */
    private String name;

    // ========== Modbus 协议配置 ==========

    /**
     * Modbus 功能码
     *
     * 取值范围：FC01-04（读线圈、读离散输入、读保持寄存器、读输入寄存器）
     */
    private Integer functionCode;
    /**
     * 寄存器起始地址
     */
    private Integer registerAddress;
    /**
     * 寄存器数量
     */
    private Integer registerCount;
    /**
     * 字节序
     *
     * 枚举 {@link IotModbusByteOrderEnum}
     */
    private String byteOrder;
    /**
     * 原始数据类型
     *
     * 枚举 {@link IotModbusRawDataTypeEnum}
     */
    private String rawDataType;
    /**
     * 缩放因子
     */
    private BigDecimal scale;
    /**
     * 轮询间隔（毫秒）
     */
    private Integer pollInterval;

}
