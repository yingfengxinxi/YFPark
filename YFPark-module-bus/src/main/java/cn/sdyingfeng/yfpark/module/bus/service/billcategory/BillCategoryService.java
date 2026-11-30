/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.service.billcategory;

import cn.sdyingfeng.yfpark.module.bus.controller.admin.billcategory.vo.BillCategoryListReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.billcategory.vo.BillCategorySaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.billcategory.BillCategoryDO;

import java.util.List;

/**
 * 账单类型 Service 接口
 *
 * @author YFPark
 */
public interface BillCategoryService {

    /**
     * 创建账单类型
     *
     * @param createReqVO 创建信息
     * @return 编号
     * @author YFPark
     */
    Long createBillCategory(BillCategorySaveReqVO createReqVO);

    /**
     * 更新账单类型
     *
     * @param updateReqVO 更新信息
     * @author YFPark
     */
    void updateBillCategory(BillCategorySaveReqVO updateReqVO);

    /**
     * 删除账单类型
     *
     * @param id 编号
     * @author YFPark
     */
    void deleteBillCategory(Long id);

    /**
     * 获得账单类型
     *
     * @param id 编号
     * @return 账单类型
     * @author YFPark
     */
    BillCategoryDO getBillCategory(Long id);

    /**
     * 获得账单类型列表（平铺，树构建由前端完成）
     *
     * @param reqVO 查询条件
     * @return 账单类型列表
     * @author YFPark
     */
    List<BillCategoryDO> getBillCategoryList(BillCategoryListReqVO reqVO);

}
