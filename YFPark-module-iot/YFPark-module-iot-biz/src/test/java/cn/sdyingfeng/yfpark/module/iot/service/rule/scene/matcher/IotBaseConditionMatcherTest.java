/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.service.rule.scene.matcher;

import cn.hutool.extra.spring.SpringUtil;
import cn.sdyingfeng.yfpark.framework.common.util.spring.SpringExpressionUtils;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.test.context.junit.jupiter.SpringJUnitConfig;

/**
 * Matcher 测试基类
 * 提供通用的 Spring 测试配置
 *
 * @author YFPark
 */
@SpringJUnitConfig
public abstract class IotBaseConditionMatcherTest {

    /**
     * 注入一下 SpringUtil，解析 EL 表达式时需要
     * {@link SpringExpressionUtils#parseExpression}
     */
    @Configuration
    static class TestConfig {

        @Bean
        public SpringUtil springUtil() {
            return new SpringUtil();
        }

    }

}
