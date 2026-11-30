/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.dal.mysql.customer;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.mybatis.core.mapper.BaseMapperX;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.customer.vo.BusCustomerPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.customer.BusCustomerDO;
import org.apache.ibatis.annotations.Mapper;

/**
 * 客户（企业）信息 Mapper
 *
 * 注意：类名加 Bus 前缀，避免与 CRM 等模块的 customerMapper 冲突
 */
@Mapper
public interface BusCustomerMapper extends BaseMapperX<BusCustomerDO> {

    /**
     * 分页查询客户
     */
    default PageResult<BusCustomerDO> selectPage(BusCustomerPageReqVO reqVO) {
        return selectPage(reqVO, new LambdaQueryWrapperX<BusCustomerDO>()
                .likeIfPresent(BusCustomerDO::getName, reqVO.getName())
                .likeIfPresent(BusCustomerDO::getContactPerson, reqVO.getContactPerson())
                .eqIfPresent(BusCustomerDO::getVillageId, reqVO.getVillageId())
                .eqIfPresent(BusCustomerDO::getStatus, reqVO.getStatus())
                .orderByDesc(BusCustomerDO::getId));
    }
}
