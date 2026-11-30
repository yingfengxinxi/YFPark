/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.mysql.commonPhone;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.mybatis.core.mapper.BaseMapperX;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.commonPhone.vo.CommonPhonePageReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.commonPhone.CommonPhoneDO;
import cn.hutool.core.util.StrUtil;
import org.apache.ibatis.annotations.Mapper;


/**
 * 常用电话管理 Mapper
 */
@Mapper
public interface CommonPhoneMapper extends BaseMapperX<CommonPhoneDO> {

    /**
     * 
     * @param reqVO 
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    default PageResult<CommonPhoneDO> selectPage(CommonPhonePageReqVO reqVO) {
        LambdaQueryWrapperX<CommonPhoneDO> lambdaQueryWrapperX = new LambdaQueryWrapperX<CommonPhoneDO>()
                .likeIfPresent(CommonPhoneDO::getName, reqVO.getName())
                .likeIfPresent(CommonPhoneDO::getPhone, reqVO.getPhone())
                .eqIfPresent(CommonPhoneDO::getStatus, reqVO.getStatus())
                .betweenIfPresent(CommonPhoneDO::getCreateTime, reqVO.getCreateTime())
                .orderByDesc(CommonPhoneDO::getCreateTime);

        if (StrUtil.isNotEmpty(reqVO.getVillageIds())) {
            lambdaQueryWrapperX.apply(reqVO.getVillageIds());
        }
        return selectPage(reqVO, lambdaQueryWrapperX);
    }

}
