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
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.PhoneCategoryPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.PhoneCategoryDO;
import org.apache.ibatis.annotations.Mapper;

/**
 * 项目电话类型 Mapper
 */
@Mapper
public interface PhoneCategoryMapper extends BaseMapperX<PhoneCategoryDO> {

    /**
     * 
     * @param reqVO 
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    default PageResult<PhoneCategoryDO> selectPage(PhoneCategoryPageReqVO reqVO) {
        return selectPage(reqVO, new LambdaQueryWrapperX<PhoneCategoryDO>()
                .eqIfPresent(PhoneCategoryDO::getOrgId, reqVO.getOrgId())
                .eqIfPresent(PhoneCategoryDO::getVillageId, reqVO.getVillageId())
                .likeIfPresent(PhoneCategoryDO::getCatName, reqVO.getCatName())
                .eqIfPresent(PhoneCategoryDO::getSort, reqVO.getSort())
                .eqIfPresent(PhoneCategoryDO::getStatus, reqVO.getStatus())
                .betweenIfPresent(PhoneCategoryDO::getCreateTime, reqVO.getCreateTime())
                .orderByDesc(PhoneCategoryDO::getCreateTime));
    }

}
