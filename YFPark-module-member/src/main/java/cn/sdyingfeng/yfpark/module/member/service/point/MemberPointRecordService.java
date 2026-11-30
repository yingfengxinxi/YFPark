/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.member.service.point;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.module.member.controller.admin.point.vo.recrod.MemberPointRecordPageReqVO;
import cn.sdyingfeng.yfpark.module.member.controller.app.point.vo.AppMemberPointRecordPageReqVO;
import cn.sdyingfeng.yfpark.module.member.dal.dataobject.point.MemberPointRecordDO;
import cn.sdyingfeng.yfpark.module.member.enums.point.MemberPointBizTypeEnum;

/**
 * 用户积分记录 Service 接口
 *
 * @author YFPark
 */
public interface MemberPointRecordService {

    /**
     * 【管理员】获得积分记录分页
     *
     * @param pageReqVO 分页查询
     * @return 签到记录分页
     */
    PageResult<MemberPointRecordDO> getPointRecordPage(MemberPointRecordPageReqVO pageReqVO);

    /**
     * 【会员】获得积分记录分页
     *
     * @param userId 用户编号
     * @param pageReqVO 分页查询
     * @return 签到记录分页
     */
    PageResult<MemberPointRecordDO> getPointRecordPage(Long userId, AppMemberPointRecordPageReqVO pageReqVO);

    /**
     * 创建用户积分记录
     *
     * @param userId  用户ID
     * @param point   变动积分
     * @param bizType 业务类型
     * @param bizId   业务编号
     */
    void createPointRecord(Long userId, Integer point, MemberPointBizTypeEnum bizType, String bizId);
}
