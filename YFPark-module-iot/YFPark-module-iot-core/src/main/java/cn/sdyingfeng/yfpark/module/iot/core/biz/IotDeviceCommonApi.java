/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.core.biz;

import cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult;
import cn.sdyingfeng.yfpark.module.iot.core.biz.dto.*;
import cn.sdyingfeng.yfpark.module.iot.core.topic.auth.IotDeviceRegisterReqDTO;
import cn.sdyingfeng.yfpark.module.iot.core.topic.auth.IotDeviceRegisterRespDTO;
import cn.sdyingfeng.yfpark.module.iot.core.topic.auth.IotSubDeviceRegisterRespDTO;

import java.util.List;

/**
 * IoT 设备通用 API
 *
 * @author YFPark
 */
public interface IotDeviceCommonApi {

    /**
     * 设备认证
     *
     * @param authReqDTO 认证请求
     * @return 认证结果
     */
    CommonResult<Boolean> authDevice(IotDeviceAuthReqDTO authReqDTO);

    /**
     * 获取设备信息
     *
     * @param infoReqDTO 设备信息请求
     * @return 设备信息
     */
    CommonResult<IotDeviceRespDTO> getDevice(IotDeviceGetReqDTO infoReqDTO);

    /**
     * 直连/网关设备动态注册（一型一密）
     *
     * @param reqDTO 动态注册请求
     * @return 注册结果（包含 DeviceSecret）
     */
    CommonResult<IotDeviceRegisterRespDTO> registerDevice(IotDeviceRegisterReqDTO reqDTO);

    /**
     * 网关子设备动态注册（网关代理转发）
     *
     * @param reqDTO 子设备注册请求（包含网关标识和子设备列表）
     * @return 注册结果列表
     */
    CommonResult<List<IotSubDeviceRegisterRespDTO>> registerSubDevices(IotSubDeviceRegisterFullReqDTO reqDTO);

    /**
     * 获取 Modbus 设备配置列表
     *
     * @param listReqDTO 查询参数
     * @return Modbus 设备配置列表
     */
    CommonResult<List<IotModbusDeviceConfigRespDTO>> getModbusDeviceConfigList(IotModbusDeviceConfigListReqDTO listReqDTO);

}
