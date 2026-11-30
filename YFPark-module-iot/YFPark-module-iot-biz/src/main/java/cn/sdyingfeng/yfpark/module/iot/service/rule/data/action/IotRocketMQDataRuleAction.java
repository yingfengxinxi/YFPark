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

import cn.sdyingfeng.yfpark.framework.common.util.json.JsonUtils;
import cn.sdyingfeng.yfpark.module.iot.core.mq.message.IotDeviceMessage;
import cn.sdyingfeng.yfpark.module.iot.dal.dataobject.rule.config.IotDataSinkRocketMQConfig;
import cn.sdyingfeng.yfpark.module.iot.enums.rule.IotDataSinkTypeEnum;
import lombok.extern.slf4j.Slf4j;
import org.apache.rocketmq.client.producer.DefaultMQProducer;
import org.apache.rocketmq.client.producer.SendResult;
import org.apache.rocketmq.client.producer.SendStatus;
import org.apache.rocketmq.common.message.Message;
import org.springframework.boot.autoconfigure.condition.ConditionalOnClass;
import org.springframework.stereotype.Component;

/**
 * RocketMQ 的 {@link IotDataRuleAction} 实现类
 *
 * @author YFPark
 */
@ConditionalOnClass(name = "org.apache.rocketmq.client.producer.DefaultMQProducer")
@Component
@Slf4j
public class IotRocketMQDataRuleAction extends
        IotDataRuleCacheableAction<IotDataSinkRocketMQConfig, DefaultMQProducer> {

    @Override
    public Integer getType() {
        return IotDataSinkTypeEnum.ROCKETMQ.getType();
    }

    @Override
    public void execute(IotDeviceMessage message, IotDataSinkRocketMQConfig config) throws Exception {
        // 1. 获取或创建 Producer
        DefaultMQProducer producer = getProducer(config);

        // 2.1 创建消息对象，指定 Topic、Tag 和消息体
        Message msg = new Message(config.getTopic(), config.getTags(), JsonUtils.toJsonByte(message));
        // 2.2 发送同步消息并处理结果
        SendResult sendResult = producer.send(msg);
        // 2.3 处理发送结果
        if (SendStatus.SEND_OK.equals(sendResult.getSendStatus())) {
            log.info("[execute][message({}) config({}) 发送成功，结果({})]", message, config, sendResult);
        } else {
            log.error("[execute][message({}) config({}) 发送失败，结果({})]", message, config, sendResult);
        }
    }

    @Override
    protected DefaultMQProducer initProducer(IotDataSinkRocketMQConfig config) throws Exception {
        DefaultMQProducer producer = new DefaultMQProducer(config.getGroup());
        producer.setNamesrvAddr(config.getNameServer());
        producer.start();
        return producer;
    }

    @Override
    protected void closeProducer(DefaultMQProducer producer) {
        producer.shutdown();
    }

}
