/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.service.bill;

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.bill.vo.BillPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.bill.vo.BillConfirmPaymentReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.bill.vo.BillSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.bill.BillDO;

/**
 * 账单 Service 接口
 *
 * @author YFPark
 */
public interface BillService {

    /**
     * 创建账单
     *
     * @param createReqVO 创建信息
     * @return 编号
     * @author YFPark
     */
    Long createBill(BillSaveReqVO createReqVO);

    /**
     * 更新账单
     *
     * @param updateReqVO 更新信息
     * @author YFPark
     */
    void updateBill(BillSaveReqVO updateReqVO);

    /**
     * 删除账单
     *
     * @param id 编号
     * @author YFPark
     */
    void deleteBill(Long id);

    /**
     * 确认收款：仅未支付账单可操作，记录实际收款金额和日期，更新状态为已支付
     *
     * @param reqVO 请求参数
     * @author YFPark
     */
    void confirmPayment(BillConfirmPaymentReqVO reqVO);

    /**
     * 作废账单：仅未支付账单可操作，更新状态为已作废
     *
     * @param id 编号
     * @author YFPark
     */
    void voidBill(Long id);

    /**
     * 获得账单
     *
     * @param id 编号
     * @return 账单
     * @author YFPark
     */
    BillDO getBill(Long id);

    /**
     * 获得账单分页
     *
     * @param pageReqVO 分页查询
     * @return 账单分页
     * @author YFPark
     */
    PageResult<BillDO> getBillPage(BillPageReqVO pageReqVO);

}
