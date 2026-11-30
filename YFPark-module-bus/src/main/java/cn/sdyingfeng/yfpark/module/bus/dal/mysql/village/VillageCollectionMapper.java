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
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.VillageCollectionPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.VillageCollectionDO;
import org.apache.ibatis.annotations.Mapper;

/**
 * 项目集合表，方便快速选择 Mapper
 */
@Mapper
public interface VillageCollectionMapper extends BaseMapperX<VillageCollectionDO> {

    /**
     * 
     * @param reqVO 
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    default PageResult<VillageCollectionDO> selectPage(VillageCollectionPageReqVO reqVO) {
        return selectPage(reqVO, new LambdaQueryWrapperX<VillageCollectionDO>()
                .eqIfPresent(VillageCollectionDO::getOrgId, reqVO.getOrgId())
                .eqIfPresent(VillageCollectionDO::getUid, reqVO.getUid())
                .likeIfPresent(VillageCollectionDO::getCollectionName, reqVO.getCollectionName())
                .eqIfPresent(VillageCollectionDO::getCollectionBuild, reqVO.getCollectionBuild())
                .eqIfPresent(VillageCollectionDO::getVillageType, reqVO.getVillageType())
                .betweenIfPresent(VillageCollectionDO::getCreateTime, reqVO.getCreateTime())
                .orderByDesc(VillageCollectionDO::getCreateTime));
    }

}
