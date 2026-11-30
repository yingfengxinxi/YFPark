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

import java.util.Map;

/**
 * IoT HTTP 配置 {@link IotAbstractDataSinkConfig} 实现类
 *
 * @author YFPark
 */
@Data
public class IotDataSinkHttpConfig extends IotAbstractDataSinkConfig {

    /**
     * 请求 URL
     */
    private String url;
    /**
     * 请求方法
     */
    private String method;
    /**
     * 请求头
     */
    private Map<String, String> headers;
    /**
     * 请求参数
     */
    private Map<String, String> query;
    /**
     * 请求体
     */
    private String body;

}