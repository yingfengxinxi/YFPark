/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.member.service.level;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageParam;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.module.member.controller.admin.level.vo.experience.MemberExperienceRecordPageReqVO;
import cn.sdyingfeng.yfpark.module.member.dal.dataobject.level.MemberExperienceRecordDO;
import cn.sdyingfeng.yfpark.module.member.enums.MemberExperienceBizTypeEnum;

/**
 * 会员经验记录 Service 接口
 *
 * @author YFPark
 */
public interface MemberExperienceRecordService {

    /**
     * 获得会员经验记录
     *
     * @param id 编号
     * @return 会员经验记录
     */
    MemberExperienceRecordDO getExperienceRecord(Long id);

    /**
     * 【管理员】获得会员经验记录分页
     *
     * @param pageReqVO 分页查询
     * @return 会员经验记录分页
     */
    PageResult<MemberExperienceRecordDO> getExperienceRecordPage(MemberExperienceRecordPageReqVO pageReqVO);

    /**
     * 【会员】获得会员经验记录分页
     *
     * @param userId 用户编号
     * @param pageParam 分页查询
     * @return 会员经验记录分页
     */
    PageResult<MemberExperienceRecordDO> getExperienceRecordPage(Long userId, PageParam pageParam);

    /**
     * 根据业务类型, 创建 经验变动记录
     *
     * @param userId          会员编号
     * @param experience      变动经验值
     * @param totalExperience 会员当前的经验
     * @param bizType         业务类型
     * @param bizId           业务ID
     */
    void createExperienceRecord(Long userId, Integer experience, Integer totalExperience,
                                MemberExperienceBizTypeEnum bizType, String bizId);

}
