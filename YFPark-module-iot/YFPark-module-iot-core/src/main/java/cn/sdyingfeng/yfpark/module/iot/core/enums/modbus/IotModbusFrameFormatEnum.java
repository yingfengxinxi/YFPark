/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.core.enums.modbus;

import cn.sdyingfeng.yfpark.framework.common.core.ArrayValuable;
import lombok.Getter;
import lombok.RequiredArgsConstructor;

import java.util.Arrays;

/**
 * IoT Modbus 数据帧格式枚举
 *
 * @author YFPark
 */
@Getter
@RequiredArgsConstructor
public enum IotModbusFrameFormatEnum implements ArrayValuable<Integer> {

    MODBUS_TCP(1),
    MODBUS_RTU(2);

    public static final Integer[] ARRAYS = Arrays.stream(values())
            .map(IotModbusFrameFormatEnum::getFormat)
            .toArray(Integer[]::new);

    /**
     * 格式
     */
    private final Integer format;

    @Override
    public Integer[] array() {
        return ARRAYS;
    }

}
