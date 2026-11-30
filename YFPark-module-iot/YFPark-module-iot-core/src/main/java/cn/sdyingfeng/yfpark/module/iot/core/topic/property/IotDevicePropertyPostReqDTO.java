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

import java.util.HashMap;
import java.util.Map;

/**
 * IoT 设备属性上报 Request DTO
 * <p>
 * 用于 {@link IotDeviceMessageMethodEnum#PROPERTY_POST} 消息的 params 参数
 * <p>
 * 本质是一个 Map，key 为属性标识符，value 为属性值
 *
 * @author YFPark
 * @see <a href="http://help.aliyun.com/zh/marketplace/device-reporting-attributes">阿里云 - 设备上报属性</a>
 */
public class IotDevicePropertyPostReqDTO extends HashMap<String, Object> {

    public IotDevicePropertyPostReqDTO() {
        super();
    }

    public IotDevicePropertyPostReqDTO(Map<String, Object> properties) {
        super(properties);
    }

    /**
     * 创建属性上报 DTO
     *
     * @param properties 属性数据
     * @return DTO 对象
     */
    public static IotDevicePropertyPostReqDTO of(Map<String, Object> properties) {
        return new IotDevicePropertyPostReqDTO(properties);
    }

}
