/*
* +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.mysql.village;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.mybatis.core.mapper.BaseMapperX;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.VillagePhonePageReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.VillagePhoneDO;
import org.apache.ibatis.annotations.Mapper;

/**
 * 项目电话 Mapper
 */
@Mapper
public interface VillagePhoneMapper extends BaseMapperX<VillagePhoneDO> {

    /**
     * 
     * @param reqVO 
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    default PageResult<VillagePhoneDO> selectPage(VillagePhonePageReqVO reqVO) {
        return selectPage(reqVO, new LambdaQueryWrapperX<VillagePhoneDO>()
                .eqIfPresent(VillagePhoneDO::getOrgId, reqVO.getOrgId())
                .eqIfPresent(VillagePhoneDO::getVillageId, reqVO.getVillageId())
                .eqIfPresent(VillagePhoneDO::getCatId, reqVO.getCatId())
                .likeIfPresent(VillagePhoneDO::getPhoneName, reqVO.getPhoneName())
                .eqIfPresent(VillagePhoneDO::getPhone, reqVO.getPhone())
                .eqIfPresent(VillagePhoneDO::getSort, reqVO.getSort())
                .eqIfPresent(VillagePhoneDO::getStatus, reqVO.getStatus())
                .eqIfPresent(VillagePhoneDO::getUrgent, reqVO.getUrgent())
                .betweenIfPresent(VillagePhoneDO::getCreateTime, reqVO.getCreateTime())
                .orderByDesc(VillagePhoneDO::getSort));
    }

}
