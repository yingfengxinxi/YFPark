/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.enums.ota;

import cn.sdyingfeng.yfpark.framework.common.core.ArrayValuable;
import lombok.Getter;
import lombok.RequiredArgsConstructor;

import java.util.Arrays;

/**
 * IoT OTA 升级任务的设备范围枚举
 *
 * @author YFPark
 */
@RequiredArgsConstructor
@Getter
public enum IotOtaTaskDeviceScopeEnum implements ArrayValuable<Integer> {

    ALL(1), // 全部设备：只包括当前产品下的设备，不包括未来创建的设备
    SELECT(2); // 指定设备

    public static final Integer[] ARRAYS = Arrays.stream(values())
            .map(IotOtaTaskDeviceScopeEnum::getScope).toArray(Integer[]::new);

    /**
     * 范围
     */
    private final Integer scope;

    @Override
    public Integer[] array() {
        return ARRAYS;
    }

}
