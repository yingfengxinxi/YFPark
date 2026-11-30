/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.promotion.enums;

/**
 * Promotion 的 WebSocket 消息类型枚举类
 *
 * @author YFPark
 */
public interface WebSocketMessageTypeConstants {

    // ======================= mall 客服 =======================

    String KEFU_MESSAGE_TYPE = "kefu_message_type"; // 客服消息类型
    String KEFU_MESSAGE_ADMIN_READ = "kefu_message_read_status_change"; // 客服消息管理员已读

}
