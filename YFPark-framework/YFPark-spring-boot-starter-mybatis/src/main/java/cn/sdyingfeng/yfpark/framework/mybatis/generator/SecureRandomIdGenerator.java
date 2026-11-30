/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.framework.mybatis.generator;

import com.baomidou.mybatisplus.core.incrementer.IdentifierGenerator;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;

/**
 * SecureRandom 主键生成器
 * 实现 IdentifierGenerator 后，MyBatis-Plus 会自动调用此生成器
 * 业务代码中无需手动设置 ID
 *
 * <p>支持跨平台：
 * <ul>
 *     <li>Windows：使用默认 SecureRandom</li>
 *     <li>Linux/Unix：使用 NativePRNGNonBlocking（非阻塞，高性能）</li>
 * </ul>
 *
 * @author YFPark
 */
@Slf4j
@Component
public class SecureRandomIdGenerator implements IdentifierGenerator {

    /**
     * 根据操作系统选择最优的 SecureRandom 算法
     */
    private static final ThreadLocal<SecureRandom> THREAD_LOCAL_RANDOM = ThreadLocal.withInitial(() -> {
        String os = System.getProperty("os.name").toLowerCase();
        boolean isWindows = os.contains("win");

        try {
            if (!isWindows) {
                // Linux/Unix/Mac 使用非阻塞算法，避免熵池耗尽导致阻塞
                log.info("检测到 {} 环境，使用 NativePRNGNonBlocking 算法", os);
                return SecureRandom.getInstance("NativePRNGNonBlocking");
            } else {
                // Windows 不支持 NativePRNGNonBlocking，使用默认算法
                log.info("检测到 Windows 环境，使用默认 SecureRandom 算法");
                return new SecureRandom();
            }
        } catch (NoSuchAlgorithmException e) {
            // 降级方案：使用默认实现
            log.warn("NativePRNGNonBlocking 算法不可用，降级使用默认 SecureRandom", e);
            return new SecureRandom();
        }
    });

    @Override
    public Number nextId(Object entity) {
        long id = Math.abs(THREAD_LOCAL_RANDOM.get().nextLong());
        // 规避 Long.MIN_VALUE 取绝对值后仍为负数的情况
        // Math.abs(Long.MIN_VALUE) = Long.MIN_VALUE（负数），特殊处理
        return id == Long.MIN_VALUE ? 0 : id;
    }

    @Override
    public String nextUUID(Object entity) {
        return IdentifierGenerator.super.nextUUID(entity);
    }
}