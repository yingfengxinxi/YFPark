/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.gateway.serialize;

import cn.sdyingfeng.yfpark.module.iot.core.enums.IotSerializeTypeEnum;
import cn.sdyingfeng.yfpark.module.iot.core.mq.message.IotDeviceMessage;

/**
 * IoT 设备消息序列化器接口
 *
 * 用于序列化和反序列化设备消息
 *
 * @author YFPark
 */
public interface IotMessageSerializer {

    /**
     * 序列化消息
     *
     * @param message 消息
     * @return 编码后的消息内容
     */
    byte[] serialize(IotDeviceMessage message);

    /**
     * 反序列化消息
     *
     * @param bytes 消息内容
     * @return 解码后的消息内容
     */
    IotDeviceMessage deserialize(byte[] bytes);

    /**
     * 获取序列化类型
     *
     * @return 序列化类型枚举
     */
    IotSerializeTypeEnum getType();

}
