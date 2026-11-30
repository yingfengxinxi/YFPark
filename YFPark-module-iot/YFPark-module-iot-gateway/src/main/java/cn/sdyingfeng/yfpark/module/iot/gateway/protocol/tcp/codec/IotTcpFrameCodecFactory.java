/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.gateway.protocol.tcp.codec;

import cn.hutool.core.lang.Assert;
import cn.hutool.core.util.ReflectUtil;
import cn.sdyingfeng.yfpark.module.iot.gateway.protocol.tcp.IotTcpConfig;

/**
 * IoT TCP 帧编解码器工厂
 *
 * @author YFPark
 */
public class IotTcpFrameCodecFactory {

    /**
     * 根据配置创建编解码器
     *
     * @param config 拆包配置
     * @return 编解码器实例，如果配置为空则返回 null
     */
    public static IotTcpFrameCodec create(IotTcpConfig.CodecConfig config) {
        Assert.notNull(config, "CodecConfig 不能为空");
        IotTcpCodecTypeEnum type = IotTcpCodecTypeEnum.of(config.getType());
        Assert.notNull(type, "不支持的 CodecType 类型：" + config.getType());
        return ReflectUtil.newInstance(type.getCodecClass(), config);
    }

}
