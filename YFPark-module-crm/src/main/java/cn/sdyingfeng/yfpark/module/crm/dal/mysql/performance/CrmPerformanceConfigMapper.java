/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.crm.dal.mysql.performance;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.mybatis.core.mapper.BaseMapperX;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.module.crm.controller.admin.performance.vo.config.CrmPerformanceConfigPageReqVO;
import cn.sdyingfeng.yfpark.module.crm.dal.dataobject.performance.CrmPerformanceConfigDO;
import org.apache.ibatis.annotations.Mapper;

import java.util.Collection;
import java.util.List;

/**
 * CRM 业绩目标配置 Mapper
 *
 * @author YFPark
 */
@Mapper
public interface CrmPerformanceConfigMapper extends BaseMapperX<CrmPerformanceConfigDO> {

    default PageResult<CrmPerformanceConfigDO> selectPage(CrmPerformanceConfigPageReqVO reqVO) {
        return selectPage(reqVO, new LambdaQueryWrapperX<CrmPerformanceConfigDO>()
                .eqIfPresent(CrmPerformanceConfigDO::getObjectId, reqVO.getObjectId())
                .eqIfPresent(CrmPerformanceConfigDO::getObjectType, reqVO.getObjectType())
                .eqIfPresent(CrmPerformanceConfigDO::getYear, reqVO.getYear())
                .eqIfPresent(CrmPerformanceConfigDO::getBizType, reqVO.getBizType())
                .orderByDesc(CrmPerformanceConfigDO::getYear)
                .orderByAsc(CrmPerformanceConfigDO::getObjectType)
                .orderByAsc(CrmPerformanceConfigDO::getObjectId)
                .orderByAsc(CrmPerformanceConfigDO::getBizType));
    }

    default CrmPerformanceConfigDO selectByObjectIdAndObjectTypeAndYearAndBizType(Long objectId, Integer objectType,
                                                                                   Integer year, Integer bizType) {
        return selectOne(new LambdaQueryWrapperX<CrmPerformanceConfigDO>()
                .eq(CrmPerformanceConfigDO::getObjectId, objectId)
                .eq(CrmPerformanceConfigDO::getObjectType, objectType)
                .eq(CrmPerformanceConfigDO::getYear, year)
                .eq(CrmPerformanceConfigDO::getBizType, bizType));
    }

    default List<CrmPerformanceConfigDO> selectListByObjectIdsAndObjectTypeAndYearAndBizType(Collection<Long> objectIds,
                                                                                             Integer objectType,
                                                                                             Integer year,
                                                                                             Integer bizType) {
        return selectList(new LambdaQueryWrapperX<CrmPerformanceConfigDO>()
                .in(CrmPerformanceConfigDO::getObjectId, objectIds)
                .eq(CrmPerformanceConfigDO::getObjectType, objectType)
                .eq(CrmPerformanceConfigDO::getYear, year)
                .eq(CrmPerformanceConfigDO::getBizType, bizType));
    }

}
