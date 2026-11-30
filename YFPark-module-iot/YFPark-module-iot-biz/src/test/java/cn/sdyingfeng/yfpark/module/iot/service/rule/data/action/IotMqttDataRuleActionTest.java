/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.service.rule.data.action;

import cn.sdyingfeng.yfpark.module.iot.enums.rule.IotDataSinkTypeEnum;
import org.eclipse.paho.client.mqttv3.MqttClient;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.Mock;
import org.mockito.MockitoAnnotations;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.Mockito.*;

/**
 * {@link IotMqttDataRuleAction} 的单元测试
 *
 * @author YFPark
 */
class IotMqttDataRuleActionTest {

    private IotMqttDataRuleAction mqttDataRuleAction;

    @Mock
    private MqttClient mqttClient;

    @BeforeEach
    public void setUp() {
        MockitoAnnotations.openMocks(this);
        mqttDataRuleAction = new IotMqttDataRuleAction();
    }

    @Test
    public void testGetType() {
        // 调用 & 断言：返回 MQTT 类型枚举值
        assertEquals(IotDataSinkTypeEnum.MQTT.getType(), mqttDataRuleAction.getType());
    }

    @Test
    public void testCloseProducer_whenConnected() throws Exception {
        // 准备：连接中状态
        when(mqttClient.isConnected()).thenReturn(true);

        // 调用
        mqttDataRuleAction.closeProducer(mqttClient);

        // 断言：先 disconnect 再 close
        verify(mqttClient, times(1)).disconnect();
        verify(mqttClient, times(1)).close();
    }

    @Test
    public void testCloseProducer_whenAlreadyDisconnected() throws Exception {
        // 准备：已断开状态
        when(mqttClient.isConnected()).thenReturn(false);

        // 调用
        mqttDataRuleAction.closeProducer(mqttClient);

        // 断言：跳过 disconnect，仅 close
        verify(mqttClient, never()).disconnect();
        verify(mqttClient, times(1)).close();
    }

}
