/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.core.biz.dto;

import cn.sdyingfeng.yfpark.module.iot.core.topic.auth.IotSubDeviceRegisterReqDTO;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.util.List;

/**
 * IoT 子设备动态注册 Request DTO
 * <p>
 * 额外包含了网关设备的标识信息
 *
 * @author YFPark
 */
@Data
public class IotSubDeviceRegisterFullReqDTO {

    /**
     * 网关设备 ProductKey
     */
    @NotEmpty(message = "网关产品标识不能为空")
    private String gatewayProductKey;

    /**
     * 网关设备 DeviceName
     */
    @NotEmpty(message = "网关设备名称不能为空")
    private String gatewayDeviceName;

    /**
     * 子设备注册列表
     */
    @NotNull(message = "子设备注册列表不能为空")
    private List<IotSubDeviceRegisterReqDTO> subDevices;

}
