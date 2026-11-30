/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.system.api.message.user;

import jakarta.validation.constraints.NotNull;
import lombok.Data;

/**
 * 管理员用户资料（昵称 / 头像）变更消息
 * <p>
 * 仅当 nickname 或 avatar 真的发生变化时才发送；订阅方据此做下游分发，
 * 例如 IM 模块向该用户的所有好友推送 FRIEND_INFO_UPDATED 通知
 *
 * @author YFPark
 */
@Data
public class AdminUserProfileUpdateMessage {

    /**
     * 用户编号
     */
    @NotNull(message = "用户编号不能为空")
    private Long userId;
    /**
     * 变更后的昵称（无变更时为 null）
     */
    private String nickname;
    /**
     * 变更后的头像（无变更时为 null）
     */
    private String avatar;

}
