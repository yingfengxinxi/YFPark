/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.system.api.mail.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.io.File;
import java.util.List;
import java.util.Map;

/**
 * 邮件发送 Request DTO
 *
 * @author YFPark
 */
@Data
public class MailSendSingleToUserReqDTO {

    /**
     * 用户编号
     *
     * 如果非空，则加载对应用户的邮箱，添加到 {@link #toMails} 中
     */
    private Long userId;

    /**
     * 收件邮箱
     */
    private List<@Email String> toMails;
    /**
     * 抄送邮箱
     */
    private List<@Email String> ccMails;
    /**
     * 密送邮箱
     */
    private List<@Email String> bccMails;


    /**
     * 邮件模板编号
     */
    @NotNull(message = "邮件模板编号不能为空")
    private String templateCode;
    /**
     * 邮件模板参数
     */
    private Map<String, Object> templateParams;

    /**
     * 附件
     */
    private File[] attachments;

}
