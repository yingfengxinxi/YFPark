/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.core.topic.property;

import cn.sdyingfeng.yfpark.module.iot.core.enums.IotDeviceMessageMethodEnum;
import cn.sdyingfeng.yfpark.module.iot.core.topic.IotDeviceIdentity;
import lombok.Data;

import java.util.List;
import java.util.Map;

/**
 * IoT 设备属性批量上报 Request DTO
 * <p>
 * 用于 {@link IotDeviceMessageMethodEnum#PROPERTY_PACK_POST} 消息的 params 参数
 *
 * @author YFPark
 * @see <a href="http://help.aliyun.com/zh/marketplace/gateway-reports-data-in-batches">阿里云 - 网关批量上报数据</a>
 */
@Data
public class IotDevicePropertyPackPostReqDTO {

    /**
     * 网关自身属性
     * <p>
     * key: 属性标识符
     * value: 属性值
     */
    private Map<String, Object> properties;

    /**
     * 网关自身事件
     * <p>
     * key: 事件标识符
     * value: 事件值对象（包含 value 和 time）
     */
    private Map<String, EventValue> events;

    /**
     * 子设备数据列表
     */
    private List<SubDeviceData> subDevices;

    /**
     * 事件值对象
     */
    @Data
    public static class EventValue {

        /**
         * 事件参数
         */
        private Object value;

        /**
         * 上报时间（毫秒时间戳）
         */
        private Long time;

    }

    /**
     * 子设备数据
     */
    @Data
    public static class SubDeviceData {

        /**
         * 子设备标识
         */
        private IotDeviceIdentity identity;

        /**
         * 子设备属性
         * <p>
         * key: 属性标识符
         * value: 属性值
         */
        private Map<String, Object> properties;

        /**
         * 子设备事件
         * <p>
         * key: 事件标识符
         * value: 事件值对象（包含 value 和 time）
         */
        private Map<String, EventValue> events;

    }

}
