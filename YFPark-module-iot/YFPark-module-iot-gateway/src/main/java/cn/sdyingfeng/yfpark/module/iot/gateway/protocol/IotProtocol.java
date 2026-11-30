/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.iot.gateway.protocol;

import cn.sdyingfeng.yfpark.module.iot.core.enums.IotProtocolTypeEnum;

/**
 * IoT 协议接口
 *
 * 定义传输层协议的生命周期管理
 *
 * @author YFPark
 */
public interface IotProtocol {

    /**
     * 获取协议实例 ID
     *
     * @return 协议实例 ID，如 "http-alink"、"tcp-binary"
     */
    String getId();

    /**
     * 获取服务器 ID（用于消息追踪，全局唯一）
     *
     * @return 服务器 ID
     */
    String getServerId();

    /**
     * 获取协议类型
     *
     * @return 协议类型枚举
     */
    IotProtocolTypeEnum getType();

    /**
     * 启动协议服务
     */
    void start();

    /**
     * 停止协议服务
     */
    void stop();

    /**
     * 检查协议服务是否正在运行
     *
     * @return 是否正在运行
     */
    boolean isRunning();

}
