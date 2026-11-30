/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.gateway.protocol.udp;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

/**
 * IoT UDP 协议配置
 *
 * @author YFPark
 */
@Data
public class IotUdpConfig {

    /**
     * 最大会话数
     */
    @NotNull(message = "最大会话数不能为空")
    @Min(value = 1, message = "最大会话数必须大于 0")
    private Integer maxSessions = 1000;
    /**
     * 会话超时时间（毫秒）
     * <p>
     * 基于 Guava Cache 的 expireAfterAccess 实现自动过期清理
     */
    @NotNull(message = "会话超时时间不能为空")
    @Min(value = 1000, message = "会话超时时间必须大于 1000 毫秒")
    private Long sessionTimeoutMs = 60000L;

    /**
     * 接收缓冲区大小（字节）
     */
    @NotNull(message = "接收缓冲区大小不能为空")
    @Min(value = 1024, message = "接收缓冲区大小必须大于 1024 字节")
    private Integer receiveBufferSize = 65536;
    /**
     * 发送缓冲区大小（字节）
     */
    @NotNull(message = "发送缓冲区大小不能为空")
    @Min(value = 1024, message = "发送缓冲区大小必须大于 1024 字节")
    private Integer sendBufferSize = 65536;

}
