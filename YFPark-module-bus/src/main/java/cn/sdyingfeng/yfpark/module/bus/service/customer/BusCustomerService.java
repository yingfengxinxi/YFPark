/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.service.customer;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.customer.vo.BusCustomerPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.customer.vo.BusCustomerRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.customer.vo.BusCustomerSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.customer.BusCustomerDO;

import java.util.List;

/**
 * 客户（企业）信息 Service 接口
 */
public interface BusCustomerService {

    /**
     * 创建客户
     *
     * @return 编号
     */
    Long createBusCustomer(BusCustomerSaveReqVO createReqVO);

    /**
     * 更新客户
     */
    void updateBusCustomer(BusCustomerSaveReqVO updateReqVO);

    /**
     * 删除客户
     */
    void deleteBusCustomer(Long id);

    /**
     * 获得客户
     */
    BusCustomerDO getBusCustomer(Long id);

    /**
     * 获得客户分页
     */
    PageResult<BusCustomerDO> getBusCustomerPage(BusCustomerPageReqVO pageReqVO);

    /**
     * 获得启用状态的客户精简列表（下拉用）
     *
     * @param villageId 园区id，可为空
     */
    List<BusCustomerDO> getCustomerSimpleList(Long villageId);

    /**
     * 填充园区名称
     */
    void fillVillageNames(List<BusCustomerRespVO> list);
}
