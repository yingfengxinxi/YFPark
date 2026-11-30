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

import lombok.Data;
import lombok.experimental.Accessors;

import java.util.Set;

/**
 * IoT Modbus 设备配置列表查询 Request DTO
 *
 * @author YFPark
 */
@Data
@Accessors(chain = true)
public class IotModbusDeviceConfigListReqDTO {

    /**
     * 状态
     */
    private Integer status;

    /**
     * 模式
     */
    private Integer mode;

    /**
     * 协议类型
     */
    private String protocolType;

    /**
     * 设备 ID 集合
     */
    private Set<Long> deviceIds;

}
