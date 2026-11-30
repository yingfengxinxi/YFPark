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

import lombok.extern.slf4j.Slf4j;
import org.eclipse.californium.core.CoapResource;
import org.eclipse.californium.core.server.resources.CoapExchange;

/**
 * IoT 网关 CoAP 协议的认证资源（/auth）
 *
 * 设备通过此资源进行认证，获取 Token
 *
 * @author YFPark
 */
@Slf4j
public class IotCoapAuthResource extends CoapResource {

    public static final String PATH = "auth";

    private final IotCoapAuthHandler authHandler;

    public IotCoapAuthResource(IotCoapAuthHandler authHandler) {
        super(PATH);
        this.authHandler = authHandler;
        log.info("[IotCoapAuthResource][创建 CoAP 认证资源: /{}]", PATH);
    }

    @Override
    public void handlePOST(CoapExchange exchange) {
        log.debug("[handlePOST][收到 /auth POST 请求]");
        authHandler.handle(exchange);
    }

}
