/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.member.convert.auth;

import cn.sdyingfeng.yfpark.module.member.controller.app.auth.vo.*;
import cn.sdyingfeng.yfpark.module.member.controller.app.social.vo.AppSocialUserUnbindReqVO;
import cn.sdyingfeng.yfpark.module.member.controller.app.user.vo.AppMemberUserResetPasswordReqVO;
import cn.sdyingfeng.yfpark.framework.common.biz.system.oauth2.dto.OAuth2AccessTokenRespDTO;
import cn.sdyingfeng.yfpark.module.system.api.sms.dto.code.SmsCodeSendReqDTO;
import cn.sdyingfeng.yfpark.module.system.api.sms.dto.code.SmsCodeUseReqDTO;
import cn.sdyingfeng.yfpark.module.system.api.sms.dto.code.SmsCodeValidateReqDTO;
import cn.sdyingfeng.yfpark.module.system.api.social.dto.SocialUserBindReqDTO;
import cn.sdyingfeng.yfpark.module.system.api.social.dto.SocialUserUnbindReqDTO;
import cn.sdyingfeng.yfpark.module.system.api.social.dto.SocialWxJsapiSignatureRespDTO;
import cn.sdyingfeng.yfpark.module.system.enums.sms.SmsSceneEnum;
import org.mapstruct.Mapper;
import org.mapstruct.factory.Mappers;

@Mapper
public interface AuthConvert {

    AuthConvert INSTANCE = Mappers.getMapper(AuthConvert.class);

    SocialUserBindReqDTO convert(Long userId, Integer userType, AppAuthSocialLoginReqVO reqVO);
    SocialUserUnbindReqDTO convert(Long userId, Integer userType, AppSocialUserUnbindReqVO reqVO);

    SmsCodeSendReqDTO convert(AppAuthSmsSendReqVO reqVO);
    SmsCodeUseReqDTO convert(AppMemberUserResetPasswordReqVO reqVO, SmsSceneEnum scene, String usedIp);
    SmsCodeUseReqDTO convert(AppAuthSmsLoginReqVO reqVO, Integer scene, String usedIp);

    AppAuthLoginRespVO convert(OAuth2AccessTokenRespDTO bean, String openid);

    SmsCodeValidateReqDTO convert(AppAuthSmsValidateReqVO bean);

    SocialWxJsapiSignatureRespDTO convert(SocialWxJsapiSignatureRespDTO bean);

}
