/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.gateway.protocol.modbus.tcpserver.handler.downstream;

import cn.sdyingfeng.yfpark.module.iot.core.messagebus.core.IotMessageBus;
import cn.sdyingfeng.yfpark.module.iot.core.mq.message.IotDeviceMessage;
import cn.sdyingfeng.yfpark.module.iot.gateway.protocol.AbstractIotProtocolDownstreamSubscriber;
import cn.sdyingfeng.yfpark.module.iot.gateway.protocol.modbus.tcpserver.IotModbusTcpServerProtocol;
import lombok.extern.slf4j.Slf4j;

/**
 * IoT Modbus TCP Server 下行消息订阅器：订阅消息总线的下行消息并转发给处理器
 *
 * @author YFPark
 */
@Slf4j
public class IotModbusTcpServerDownstreamSubscriber extends AbstractIotProtocolDownstreamSubscriber {

    private final IotModbusTcpServerDownstreamHandler downstreamHandler;

    public IotModbusTcpServerDownstreamSubscriber(IotModbusTcpServerProtocol protocol,
                                                  IotModbusTcpServerDownstreamHandler downstreamHandler,
                                                  IotMessageBus messageBus) {
        super(protocol, messageBus);
        this.downstreamHandler = downstreamHandler;
    }

    @Override
    protected void handleMessage(IotDeviceMessage message) {
        downstreamHandler.handle(message);
    }

}
