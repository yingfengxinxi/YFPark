/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.mysql.billcategory;

import cn.sdyingfeng.yfpark.framework.mybatis.core.mapper.BaseMapperX;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.billcategory.vo.BillCategoryListReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.billcategory.BillCategoryDO;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

/**
 * 账单类型 Mapper
 *
 * @author YFPark
 */
@Mapper
public interface BillCategoryMapper extends BaseMapperX<BillCategoryDO> {

    default List<BillCategoryDO> selectList(BillCategoryListReqVO reqVO) {
        return selectList(new LambdaQueryWrapperX<BillCategoryDO>()
                .likeIfPresent(BillCategoryDO::getName, reqVO.getName())
                .likeIfPresent(BillCategoryDO::getCode, reqVO.getCode())
                .eqIfPresent(BillCategoryDO::getStatus, reqVO.getStatus()));
    }

    default BillCategoryDO selectByCode(String code) {
        return selectOne(BillCategoryDO::getCode, code);
    }

    default Long selectCountByParentId(Long parentId) {
        return selectCount(BillCategoryDO::getParentId, parentId);
    }

}
