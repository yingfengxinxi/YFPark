/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.framework.idempotent.config;

import cn.sdyingfeng.yfpark.framework.idempotent.core.aop.IdempotentAspect;
import cn.sdyingfeng.yfpark.framework.idempotent.core.keyresolver.impl.DefaultIdempotentKeyResolver;
import cn.sdyingfeng.yfpark.framework.idempotent.core.keyresolver.impl.ExpressionIdempotentKeyResolver;
import cn.sdyingfeng.yfpark.framework.idempotent.core.keyresolver.IdempotentKeyResolver;
import cn.sdyingfeng.yfpark.framework.idempotent.core.keyresolver.impl.UserIdempotentKeyResolver;
import cn.sdyingfeng.yfpark.framework.idempotent.core.redis.IdempotentRedisDAO;
import org.springframework.boot.autoconfigure.AutoConfiguration;
import cn.sdyingfeng.yfpark.framework.redis.config.YFParkRedisAutoConfiguration;
import org.springframework.context.annotation.Bean;
import org.springframework.data.redis.core.StringRedisTemplate;

import java.util.List;

@AutoConfiguration(after = YFParkRedisAutoConfiguration.class)
public class YFParkIdempotentConfiguration {

    @Bean
    public IdempotentAspect idempotentAspect(List<IdempotentKeyResolver> keyResolvers, IdempotentRedisDAO idempotentRedisDAO) {
        return new IdempotentAspect(keyResolvers, idempotentRedisDAO);
    }

    @Bean
    public IdempotentRedisDAO idempotentRedisDAO(StringRedisTemplate stringRedisTemplate) {
        return new IdempotentRedisDAO(stringRedisTemplate);
    }

    // ========== 各种 IdempotentKeyResolver Bean ==========

    @Bean
    public DefaultIdempotentKeyResolver defaultIdempotentKeyResolver() {
        return new DefaultIdempotentKeyResolver();
    }

    @Bean
    public UserIdempotentKeyResolver userIdempotentKeyResolver() {
        return new UserIdempotentKeyResolver();
    }

    @Bean
    public ExpressionIdempotentKeyResolver expressionIdempotentKeyResolver() {
        return new ExpressionIdempotentKeyResolver();
    }

}
