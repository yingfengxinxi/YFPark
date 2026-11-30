/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.member.convert.signin;

import cn.sdyingfeng.yfpark.module.member.controller.admin.signin.vo.config.MemberSignInConfigCreateReqVO;
import cn.sdyingfeng.yfpark.module.member.controller.admin.signin.vo.config.MemberSignInConfigRespVO;
import cn.sdyingfeng.yfpark.module.member.controller.admin.signin.vo.config.MemberSignInConfigUpdateReqVO;
import cn.sdyingfeng.yfpark.module.member.controller.app.signin.vo.config.AppMemberSignInConfigRespVO;
import cn.sdyingfeng.yfpark.module.member.dal.dataobject.signin.MemberSignInConfigDO;
import org.mapstruct.Mapper;
import org.mapstruct.factory.Mappers;

import java.util.List;

/**
 * 签到规则 Convert
 *
 * @author YFPark
 */
@Mapper
public interface MemberSignInConfigConvert {

    MemberSignInConfigConvert INSTANCE = Mappers.getMapper(MemberSignInConfigConvert.class);

    MemberSignInConfigDO convert(MemberSignInConfigCreateReqVO bean);

    MemberSignInConfigDO convert(MemberSignInConfigUpdateReqVO bean);

    MemberSignInConfigRespVO convert(MemberSignInConfigDO bean);

    List<MemberSignInConfigRespVO> convertList(List<MemberSignInConfigDO> list);

    List<AppMemberSignInConfigRespVO> convertList02(List<MemberSignInConfigDO> list);

}
