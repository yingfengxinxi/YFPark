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
 * IoT 设备属性设置 Request DTO
 * <p>
 * 用于 {@link IotDeviceMessageMethodEnum#PROPERTY_SET} 下行消息的 params 参数
 * <p>
 * 本质是一个 Map，key 为属性标识符，value 为属性值
 *
 * @author YFPark
 */
public class IotDevicePropertySetReqDTO extends HashMap<String, Object> {

    public IotDevicePropertySetReqDTO() {
        super();
    }

    public IotDevicePropertySetReqDTO(Map<String, Object> properties) {
        super(properties);
    }

    /**
     * 创建属性设置 DTO
     *
     * @param properties 属性数据
     * @return DTO 对象
     */
    public static IotDevicePropertySetReqDTO of(Map<String, Object> properties) {
        return new IotDevicePropertySetReqDTO(properties);
    }

}
