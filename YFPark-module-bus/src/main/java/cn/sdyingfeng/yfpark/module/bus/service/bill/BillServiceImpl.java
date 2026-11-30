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
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.bill.vo.BillConfirmPaymentReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.bill.vo.BillPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.bill.vo.BillSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.bill.BillDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.billcategory.BillCategoryDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.customer.BusCustomerDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.RoomDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.VillageDO;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.bill.BillMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.billcategory.BillCategoryMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.customer.BusCustomerMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.RoomMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.VillageMapper;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;
import org.springframework.validation.annotation.Validated;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Deque;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.stream.Collectors;

import static cn.sdyingfeng.yfpark.framework.common.exception.util.ServiceExceptionUtil.exception;
import static cn.sdyingfeng.yfpark.module.bus.enums.ErrorCodeConstants.*;

/**
 * 账单 Service 实现类
 */
@Service
@Validated
public class BillServiceImpl implements BillService {

    @Resource
    private BillMapper billMapper;

    @Resource
    private BillCategoryMapper billCategoryMapper;

    @Resource
    private VillageMapper villageMapper;

    @Resource
    private RoomMapper roomMapper;

    @Resource
    private BusCustomerMapper customerMapper;

    @Override
    public Long createBill(BillSaveReqVO createReqVO) {
        // 校验费用类型、账期，并计算金额
        BillDO bill = validateAndBuild(null, createReqVO);
        // 插入账单
        billMapper.insert(bill);
        return bill.getId();
    }

    @Override
    public void updateBill(BillSaveReqVO updateReqVO) {
        // 校验存在
        validateBillExists(updateReqVO.getId());
        // 校验费用类型、账期，并计算金额
        BillDO bill = validateAndBuild(updateReqVO.getId(), updateReqVO);
        // 更新账单
        billMapper.updateById(bill);
    }

    @Override
    public void deleteBill(Long id) {
        // 校验存在
        validateBillExists(id);
        // 删除账单
        billMapper.deleteById(id);
    }

    @Override
    public void confirmPayment(BillConfirmPaymentReqVO reqVO) {
        // 校验存在
        BillDO bill = billMapper.selectById(reqVO.getId());
        if (bill == null) {
            throw exception(BILL_NOT_EXISTS);
        }
        // 仅未支付账单可确认收款
        if (!BillDO.STATUS_UNPAID.equals(bill.getStatus())) {
            throw exception(BILL_CONFIRM_STATUS_ERROR);
        }
        // 更新状态为已支付，并记录实际收款金额、实际收款日期
        BillDO updateObj = new BillDO();
        updateObj.setId(reqVO.getId());
        updateObj.setStatus(BillDO.STATUS_PAID);
        updateObj.setActualAmount(reqVO.getActualAmount());
        updateObj.setActualPayDate(reqVO.getActualPayDate());
        billMapper.updateById(updateObj);
    }

    @Override
    public void voidBill(Long id) {
        // 校验存在
        BillDO bill = billMapper.selectById(id);
        if (bill == null) {
            throw exception(BILL_NOT_EXISTS);
        }
        // 已作废的账单不能重复作废（未支付、已支付均可作废）
        if (BillDO.STATUS_VOIDED.equals(bill.getStatus())) {
            throw exception(BILL_VOID_STATUS_ERROR);
        }
        // 更新状态为已作废
        BillDO updateObj = new BillDO();
        updateObj.setId(id);
        updateObj.setStatus(BillDO.STATUS_VOIDED);
        billMapper.updateById(updateObj);
    }

    private void validateBillExists(Long id) {
        if (billMapper.selectById(id) == null) {
            throw exception(BILL_NOT_EXISTS);
        }
    }

    /**
     * 校验费用类型存在、账期范围，计算不含税金额与税额，组装 DO
     */
    private BillDO validateAndBuild(Long id, BillSaveReqVO reqVO) {
        // 1. 校验费用类型存在，并冗余名称
        BillCategoryDO category = billCategoryMapper.selectById(reqVO.getFeeCategoryId());
        if (category == null) {
            throw exception(BILL_FEE_CATEGORY_NOT_EXISTS);
        }
        // 2. 校验账期范围
        if (reqVO.getBillStartDate() != null && reqVO.getBillEndDate() != null
                && reqVO.getBillStartDate().isAfter(reqVO.getBillEndDate())) {
            throw exception(BILL_DATE_RANGE_INVALID);
        }
        // 3. 组装 DO
        BillDO bill = BeanUtils.toBean(reqVO, BillDO.class);
        bill.setFeeCategoryName(category.getName());
        // 4. 计算金额（四舍五入保留 2 位）
        calculateAmount(bill, reqVO.getTaxRule(), reqVO.getTaxRate(),
                reqVO.getAmountWithTax(), reqVO.getAmountWithoutTax());
        return bill;
    }

    /**
     * 根据计税规则计算金额：
     * 含税录入：不含税 = 含税 / (1 + 税率%)，税额 = 含税 - 不含税
     * 不含税录入：含税 = 不含税 * (1 + 税率%)，税额 = 含税 - 不含税
     */
    private void calculateAmount(BillDO bill, Integer taxRule, BigDecimal taxRate,
                                 BigDecimal amountWithTax, BigDecimal amountWithoutTax) {
        BigDecimal rate = taxRate == null ? BigDecimal.ZERO : taxRate;
        BigDecimal factor = BigDecimal.ONE.add(rate.divide(BigDecimal.valueOf(100), 6, RoundingMode.HALF_UP));
        if (BillDO.TAX_RULE_WITH_TAX.equals(taxRule)) {
            BigDecimal withTax = amountWithTax == null ? BigDecimal.ZERO : amountWithTax;
            BigDecimal withoutTax = withTax.divide(factor, 2, RoundingMode.HALF_UP);
            bill.setAmountWithTax(withTax.setScale(2, RoundingMode.HALF_UP));
            bill.setAmountWithoutTax(withoutTax);
            bill.setTaxAmount(withTax.subtract(withoutTax).setScale(2, RoundingMode.HALF_UP));
        } else {
            BigDecimal withoutTax = amountWithoutTax == null ? BigDecimal.ZERO : amountWithoutTax;
            BigDecimal withTax = withoutTax.multiply(factor).setScale(2, RoundingMode.HALF_UP);
            bill.setAmountWithTax(withTax);
            bill.setAmountWithoutTax(withoutTax.setScale(2, RoundingMode.HALF_UP));
            bill.setTaxAmount(withTax.subtract(withoutTax).setScale(2, RoundingMode.HALF_UP));
        }
    }

    @Override
    public BillDO getBill(Long id) {
        BillDO bill = billMapper.selectById(id);
        if (bill != null) {
            fillNames(Collections.singletonList(bill));
        }
        return bill;
    }

    @Override
    public PageResult<BillDO> getBillPage(BillPageReqVO pageReqVO) {
        // 选中费用类型时，查询该类型及其子孙类型下的账单（子孙 id 在 Service 收集）
        List<Long> feeCategoryIds = null;
        if (pageReqVO.getFeeCategoryId() != null) {
            feeCategoryIds = getSelfAndChildIds(pageReqVO.getFeeCategoryId());
        }
        PageResult<BillDO> pageResult = billMapper.selectPage(pageReqVO, feeCategoryIds);
        // 填充项目、房间、企业名称（表内只存 id）
        fillNames(pageResult.getList());
        return pageResult;
    }

    /**
     * 批量填充项目、房间、企业名称（避免逐条查询）
     */
    private void fillNames(List<BillDO> bills) {
        if (bills == null || bills.isEmpty()) {
            return;
        }
        Set<Long> villageIds = bills.stream().map(BillDO::getVillageId)
                .filter(Objects::nonNull).collect(Collectors.toSet());
        Set<Long> roomIds = bills.stream().map(BillDO::getRoomId)
                .filter(Objects::nonNull).collect(Collectors.toSet());
        Set<Long> customerIds = bills.stream().map(BillDO::getCustomerId)
                .filter(Objects::nonNull).collect(Collectors.toSet());
        // 批量查询名称，构建 id -> name 映射
        Map<Long, String> villageNameMap = villageIds.isEmpty() ? Collections.emptyMap()
                : villageMapper.selectBatchIds(villageIds).stream()
                        .filter(v -> v.getName() != null)
                        .collect(Collectors.toMap(VillageDO::getId, VillageDO::getName));
        Map<Long, String> roomNameMap = roomIds.isEmpty() ? Collections.emptyMap()
                : roomMapper.selectBatchIds(roomIds).stream()
                        .filter(r -> r.getRoomName() != null)
                        .collect(Collectors.toMap(RoomDO::getId, RoomDO::getRoomName));
        Map<Long, String> customerNameMap = customerIds.isEmpty() ? Collections.emptyMap()
                : customerMapper.selectBatchIds(customerIds).stream()
                        .filter(c -> c.getName() != null)
                        .collect(Collectors.toMap(BusCustomerDO::getId, BusCustomerDO::getName));
        bills.forEach(bill -> {
            bill.setVillageName(villageNameMap.get(bill.getVillageId()));
            bill.setRoomName(roomNameMap.get(bill.getRoomId()));
            bill.setCustomerName(customerNameMap.get(bill.getCustomerId()));
        });
    }

    /**
     * 收集指定账单类型及其所有子孙类型的 id
     *
     * @param id 账单类型编号
     * @return 该类型及子孙类型的 id 集合
     */
    private List<Long> getSelfAndChildIds(Long id) {
        List<Long> ids = new ArrayList<>();
        ids.add(id);
        // 按父级 id 分组，逐层向下收集
        Map<Long, List<BillCategoryDO>> childMap = billCategoryMapper.selectList().stream()
                .filter(c -> c.getParentId() != null && c.getParentId() != 0)
                .collect(Collectors.groupingBy(BillCategoryDO::getParentId));
        Deque<Long> stack = new ArrayDeque<>(ids);
        while (!stack.isEmpty()) {
            List<BillCategoryDO> children = childMap.get(stack.pop());
            if (children != null) {
                for (BillCategoryDO child : children) {
                    ids.add(child.getId());
                    stack.push(child.getId());
                }
            }
        }
        return ids;
    }

}
