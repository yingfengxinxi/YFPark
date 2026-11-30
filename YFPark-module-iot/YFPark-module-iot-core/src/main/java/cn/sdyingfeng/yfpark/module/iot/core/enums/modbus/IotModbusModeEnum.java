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
 * IoT Modbus 工作模式枚举
 *
 * @author YFPark
 */
@Getter
@RequiredArgsConstructor
public enum IotModbusModeEnum implements ArrayValuable<Integer> {

    POLLING(1, "云端轮询"),
    ACTIVE_REPORT(2, "边缘采集");

    public static final Integer[] ARRAYS = Arrays.stream(values())
            .map(IotModbusModeEnum::getMode)
            .toArray(Integer[]::new);

    /**
     * 工作模式
     */
    private final Integer mode;
    /**
     * 模式名称
     */
    private final String name;

    @Override
    public Integer[] array() {
        return ARRAYS;
    }

}
