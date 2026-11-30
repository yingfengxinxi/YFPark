/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.member.convert.level;

import cn.sdyingfeng.yfpark.module.member.api.level.dto.MemberLevelRespDTO;
import cn.sdyingfeng.yfpark.module.member.controller.admin.level.vo.level.MemberLevelCreateReqVO;
import cn.sdyingfeng.yfpark.module.member.controller.admin.level.vo.level.MemberLevelRespVO;
import cn.sdyingfeng.yfpark.module.member.controller.admin.level.vo.level.MemberLevelSimpleRespVO;
import cn.sdyingfeng.yfpark.module.member.controller.admin.level.vo.level.MemberLevelUpdateReqVO;
import cn.sdyingfeng.yfpark.module.member.controller.app.level.vo.level.AppMemberLevelRespVO;
import cn.sdyingfeng.yfpark.module.member.dal.dataobject.level.MemberLevelDO;
import org.mapstruct.Mapper;
import org.mapstruct.factory.Mappers;

import java.util.List;

/**
 * 会员等级 Convert
 *
 * @author YFPark
 */
@Mapper
public interface MemberLevelConvert {

    MemberLevelConvert INSTANCE = Mappers.getMapper(MemberLevelConvert.class);

    MemberLevelDO convert(MemberLevelCreateReqVO bean);

    MemberLevelDO convert(MemberLevelUpdateReqVO bean);

    MemberLevelRespVO convert(MemberLevelDO bean);

    List<MemberLevelRespVO> convertList(List<MemberLevelDO> list);

    List<MemberLevelSimpleRespVO> convertSimpleList(List<MemberLevelDO> list);

    List<AppMemberLevelRespVO> convertList02(List<MemberLevelDO> list);

    MemberLevelRespDTO convert02(MemberLevelDO bean);

}
