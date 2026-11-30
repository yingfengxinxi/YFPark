/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.gateway.service.device.message;

import cn.sdyingfeng.yfpark.module.iot.core.enums.IotSerializeTypeEnum;
import cn.sdyingfeng.yfpark.module.iot.core.mq.message.IotDeviceMessage;

/**
 * IoT 设备消息 Service 接口
 *
 * @author YFPark
 */
public interface IotDeviceMessageService {

    /**
     * 序列化消息
     *
     * @param message    消息
     * @param productKey 产品 Key
     * @param deviceName 设备名称
     * @return 序列化后的消息内容
     */
    byte[] serializeDeviceMessage(IotDeviceMessage message,
                                  String productKey, String deviceName);

    /**
     * 序列化消息
     *
     * @param message       消息
     * @param serializeType 序列化类型
     * @return 序列化后的消息内容
     */
    byte[] serializeDeviceMessage(IotDeviceMessage message,
                                  IotSerializeTypeEnum serializeType);

    /**
     * 反序列化消息
     *
     * @param bytes      消息内容
     * @param productKey 产品 Key
     * @param deviceName 设备名称
     * @return 反序列化后的消息内容
     */
    IotDeviceMessage deserializeDeviceMessage(byte[] bytes,
                                              String productKey, String deviceName);

    /**
     * 反序列化消息
     *
     * @param bytes         消息内容
     * @param serializeType 序列化类型
     * @return 反序列化后的消息内容
     */
    IotDeviceMessage deserializeDeviceMessage(byte[] bytes, IotSerializeTypeEnum serializeType);

    /**
     * 发送消息
     *
     * @param message    消息
     * @param productKey 产品 Key
     * @param deviceName 设备名称
     * @param serverId   设备连接的 serverId
     */
    void sendDeviceMessage(IotDeviceMessage message,
                           String productKey, String deviceName, String serverId);

}
