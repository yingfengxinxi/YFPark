/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.system.mq.producer.user;

import cn.sdyingfeng.yfpark.module.system.api.message.user.AdminUserProfileUpdateMessage;
import jakarta.annotation.Resource;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.ApplicationContext;
import org.springframework.stereotype.Component;

/**
 * 管理员用户 Producer
 *
 * @author YFPark
 */
@Slf4j
@Component
public class AdminUserProducer {

    @Resource
    private ApplicationContext applicationContext;

    /**
     * 发送 {@link AdminUserProfileUpdateMessage} 消息
     *
     * @param userId   用户编号
     * @param nickname 变更后的昵称（无变更传 null）
     * @param avatar   变更后的头像（无变更传 null）
     */
    public void sendUserProfileUpdateMessage(Long userId, String nickname, String avatar) {
        applicationContext.publishEvent(new AdminUserProfileUpdateMessage()
                .setUserId(userId).setNickname(nickname).setAvatar(avatar));
    }

}
