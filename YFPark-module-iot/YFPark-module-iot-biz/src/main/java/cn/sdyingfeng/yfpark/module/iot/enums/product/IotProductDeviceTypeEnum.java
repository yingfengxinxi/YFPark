/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.enums.product;

import cn.sdyingfeng.yfpark.framework.common.core.ArrayValuable;
import lombok.AllArgsConstructor;
import lombok.Getter;

import java.util.Arrays;

/**
 * IoT 产品的设备类型
 *
 * @author YFPark
 */
@AllArgsConstructor
@Getter
public enum IotProductDeviceTypeEnum implements ArrayValuable<Integer> {

    DIRECT(0, "直连设备"),
    GATEWAY_SUB(1, "网关子设备"),
    GATEWAY(2, "网关设备");

    /**
     * 类型
     */
    private final Integer type;

    /**
     * 描述
     */
    private final String description;

    public static final Integer[] ARRAYS = Arrays.stream(values()).map(IotProductDeviceTypeEnum::getType).toArray(Integer[]::new);

    @Override
    public Integer[] array() {
        return ARRAYS;
    }

    /**
     * 判断是否是网关
     *
     * @param type 类型
     * @return 是否是网关
     */
    public static boolean isGateway(Integer type) {
        return GATEWAY.getType().equals(type);
    }

    /**
     * 判断是否是网关子设备
     *
     * @param type 类型
     * @return 是否是网关子设备
     */
    public static boolean isGatewaySub(Integer type) {
        return GATEWAY_SUB.getType().equals(type);
    }

}
