/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.gateway.protocol.coap.handler.upstream;

import cn.hutool.core.lang.Assert;
import cn.hutool.core.map.MapUtil;
import cn.hutool.core.util.BooleanUtil;
import cn.hutool.extra.spring.SpringUtil;
import cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult;
import cn.sdyingfeng.yfpark.module.iot.core.biz.IotDeviceCommonApi;
import cn.sdyingfeng.yfpark.module.iot.core.biz.dto.IotDeviceAuthReqDTO;
import cn.sdyingfeng.yfpark.module.iot.core.mq.message.IotDeviceMessage;
import cn.sdyingfeng.yfpark.module.iot.core.topic.IotDeviceIdentity;
import cn.sdyingfeng.yfpark.module.iot.gateway.service.auth.IotDeviceTokenService;
import cn.sdyingfeng.yfpark.module.iot.gateway.service.device.message.IotDeviceMessageService;
import lombok.extern.slf4j.Slf4j;
import org.eclipse.californium.core.server.resources.CoapExchange;

import static cn.sdyingfeng.yfpark.framework.common.exception.util.ServiceExceptionUtil.exception;
import static cn.sdyingfeng.yfpark.module.iot.gateway.enums.ErrorCodeConstants.DEVICE_AUTH_FAIL;

/**
 * IoT 网关 CoAP 协议的【认证】处理器
 *
 * @author YFPark
 */
@Slf4j
public class IotCoapAuthHandler extends IotCoapAbstractHandler {

    private final String serverId;

    private final IotDeviceTokenService deviceTokenService;
    private final IotDeviceCommonApi deviceApi;
    private final IotDeviceMessageService deviceMessageService;

    public IotCoapAuthHandler(String serverId) {
        this.serverId = serverId;
        this.deviceTokenService = SpringUtil.getBean(IotDeviceTokenService.class);
        this.deviceApi = SpringUtil.getBean(IotDeviceCommonApi.class);
        this.deviceMessageService = SpringUtil.getBean(IotDeviceMessageService.class);
    }

    @Override
    @SuppressWarnings("DuplicatedCode")
    protected CommonResult<Object> handle0(CoapExchange exchange) {
        // 1. 解析参数
        IotDeviceAuthReqDTO request = deserializeRequest(exchange, IotDeviceAuthReqDTO.class);
        Assert.notNull(request, "请求体不能为空");
        Assert.notBlank(request.getClientId(), "clientId 不能为空");
        Assert.notBlank(request.getUsername(), "username 不能为空");
        Assert.notBlank(request.getPassword(), "password 不能为空");

        // 2.1 执行认证
        CommonResult<Boolean> result = deviceApi.authDevice(request);
        result.checkError();
        if (BooleanUtil.isFalse(result.getData())) {
            throw exception(DEVICE_AUTH_FAIL);
        }
        // 2.2 生成 Token
        IotDeviceIdentity deviceInfo = deviceTokenService.parseUsername(request.getUsername());
        Assert.notNull(deviceInfo, "设备信息不能为空");
        String token = deviceTokenService.createToken(deviceInfo.getProductKey(), deviceInfo.getDeviceName());
        Assert.notBlank(token, "生成 token 不能为空");

        // 3. 执行上线
        IotDeviceMessage message = IotDeviceMessage.buildStateUpdateOnline();
        deviceMessageService.sendDeviceMessage(message,
                deviceInfo.getProductKey(), deviceInfo.getDeviceName(), serverId);

        // 4. 构建响应数据
        return CommonResult.success(MapUtil.of("token", token));
    }

}
