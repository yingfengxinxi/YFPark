/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.dal.dataobject.rule.config;

import lombok.Data;

/**
 * IoT RocketMQ 配置 {@link IotAbstractDataSinkConfig} 实现类
 *
 * @author YFPark
 */
@Data
public class IotDataSinkRocketMQConfig extends IotAbstractDataSinkConfig {

    /**
     * RocketMQ 名称服务器地址
     */
    private String nameServer;
    /**
     * 访问密钥
     */
    private String accessKey;
    /**
     * 秘密钥匙
     */
    private String secretKey;

    /**
     * 生产者组
     */
    private String group;
    /**
     * 主题
     */
    private String topic;
    /**
     * 标签
     */
    private String tags;

}