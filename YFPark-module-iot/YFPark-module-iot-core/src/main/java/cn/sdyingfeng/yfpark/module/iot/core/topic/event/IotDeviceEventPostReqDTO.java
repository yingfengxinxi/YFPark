/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.core.topic.event;

import cn.sdyingfeng.yfpark.module.iot.core.enums.IotDeviceMessageMethodEnum;
import lombok.Data;

/**
 * IoT 设备事件上报 Request DTO
 * <p>
 * 用于 {@link IotDeviceMessageMethodEnum#EVENT_POST} 消息的 params 参数
 *
 * @author YFPark
 * @see <a href="http://help.aliyun.com/zh/marketplace/device-reporting-events">阿里云 - 设备上报事件</a>
 */
@Data
public class IotDeviceEventPostReqDTO {

    /**
     * 事件标识符
     */
    private String identifier;

    /**
     * 事件输出参数
     */
    private Object value;

    /**
     * 上报时间（毫秒时间戳，可选）
     */
    private Long time;

    /**
     * 创建事件上报 DTO
     *
     * @param identifier 事件标识符
     * @param value   事件值
     * @return DTO 对象
     */
    public static IotDeviceEventPostReqDTO of(String identifier, Object value) {
        return of(identifier, value, null);
    }

    /**
     * 创建事件上报 DTO（带时间）
     *
     * @param identifier 事件标识符
     * @param value   事件值
     * @param time    上报时间
     * @return DTO 对象
     */
    public static IotDeviceEventPostReqDTO of(String identifier, Object value, Long time) {
        return new IotDeviceEventPostReqDTO().setIdentifier(identifier).setValue(value).setTime(time);
    }

}
