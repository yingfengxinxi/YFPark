/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.service.contract;

import cn.hutool.core.collection.CollUtil;
import cn.hutool.core.util.StrUtil;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.framework.security.core.util.SecurityFrameworkUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.bill.vo.BillSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.contract.vo.ContractAuditReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.contract.vo.ContractPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.contract.vo.ContractSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.bill.BillDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.contract.ContractBillItem;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.contract.ContractDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.customer.BusCustomerDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.RoomDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.VillageDO;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.bill.BillMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.contract.BusContractMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.customer.BusCustomerMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.RoomMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.VillageMapper;
import cn.sdyingfeng.yfpark.module.bus.enums.contract.ContractStatusEnum;
import cn.sdyingfeng.yfpark.module.bus.service.bill.BillService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import jakarta.annotation.Resource;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.validation.annotation.Validated;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;

import static cn.sdyingfeng.yfpark.framework.common.exception.util.ServiceExceptionUtil.exception;
import static cn.sdyingfeng.yfpark.module.bus.enums.ErrorCodeConstants.*;

/**
 * 合同 Service 实现类
 */
@Service
@Validated
public class ContractServiceImpl implements ContractService {

    /**
     * 合同编号前缀
     */
    private static final String CONTRACT_NO_PREFIX = "HT";
    /**
     * 编号中的日期格式
     */
    private static final DateTimeFormatter DATE_NO_FORMAT = DateTimeFormatter.BASIC_ISO_DATE;
    /**
     * 房间状态：出租中
     */
    private static final Integer ROOM_STATUS_RENTED = 30;
    /**
     * 房间状态：空置
     */
    private static final Integer ROOM_STATUS_VACANT = 10;
    /**
     * 占用房间的合同状态（审核中、已生效）
     */
    private static final List<String> OCCUPY_STATUSES = Arrays.asList(
            ContractStatusEnum.AUDITING.getStatus(), ContractStatusEnum.EFFECTIVE.getStatus());

    @Resource
    private BusContractMapper busContractMapper;
    @Resource
    private RoomMapper roomMapper;
    @Resource
    private VillageMapper villageMapper;
    @Resource
    private BusCustomerMapper customerMapper;
    @Resource
    private BillService billService;
    @Resource
    private BillMapper billMapper;

    @Override
    @Transactional(rollbackFor = Exception.class)
    public Long createContract(ContractSaveReqVO createReqVO) {
        // 校验房间、客户与日期
        validateRoomAndCustomer(createReqVO.getRoomId(), createReqVO.getCustomerId());
        validateDateRange(createReqVO.getStartDate(), createReqVO.getEndDate());
        // 新建合同固定为草稿
        ContractDO contract = BeanUtils.toBean(createReqVO, ContractDO.class);
        contract.setId(null);
        contract.setStatus(ContractStatusEnum.DRAFT.getStatus());
        contract.setBillJson(createReqVO.getBillItems());
        insertWithContractNo(contract);
        return contract.getId();
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void updateContract(ContractSaveReqVO updateReqVO) {
        ContractDO existing = validateContractExists(updateReqVO.getId());
        // 仅草稿、已驳回可修改
        if (!isStatus(existing.getStatus(), ContractStatusEnum.DRAFT, ContractStatusEnum.REJECTED)) {
            throw exception(CONTRACT_STATUS_NOT_ALLOWED);
        }
        validateRoomAndCustomer(updateReqVO.getRoomId(), updateReqVO.getCustomerId());
        validateDateRange(updateReqVO.getStartDate(), updateReqVO.getEndDate());
        ContractDO updateObj = BeanUtils.toBean(updateReqVO, ContractDO.class);
        // 编号与状态不允许在此处修改
        updateObj.setContractNo(null);
        updateObj.setStatus(null);
        updateObj.setBillJson(updateReqVO.getBillItems());
        busContractMapper.updateById(updateObj);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void deleteContract(Long id) {
        ContractDO contract = validateContractExists(id);
        // 仅草稿、已驳回可删除
        if (!isStatus(contract.getStatus(), ContractStatusEnum.DRAFT, ContractStatusEnum.REJECTED)) {
            throw exception(CONTRACT_STATUS_NOT_ALLOWED);
        }
        busContractMapper.deleteById(id);
    }

    @Override
    public ContractDO getContract(Long id) {
        ContractDO contract = validateContractExists(id);
        // 查询时动态判断是否到期
        expireIfNecessary(contract);
        fillNames(Collections.singletonList(contract));
        return contract;
    }

    @Override
    public PageResult<ContractDO> getContractPage(ContractPageReqVO pageReqVO) {
        // 查询前先把已过期的生效合同置为已到期，避免依赖定时任务
        busContractMapper.updateExpired(LocalDate.now());
        PageResult<ContractDO> pageResult = busContractMapper.selectPage(pageReqVO);
        fillNames(pageResult.getList());
        return pageResult;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void submitAudit(Long id) {
        ContractDO contract = validateContractExists(id);
        // 仅草稿、已驳回可提交审核
        if (!isStatus(contract.getStatus(), ContractStatusEnum.DRAFT, ContractStatusEnum.REJECTED)) {
            throw exception(CONTRACT_STATUS_NOT_ALLOWED);
        }
        ContractDO updateObj = new ContractDO();
        updateObj.setId(id);
        updateObj.setStatus(ContractStatusEnum.AUDITING.getStatus());
        // 清空上次驳回原因
        updateObj.setRejectReason("");
        busContractMapper.updateById(updateObj);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void auditContract(ContractAuditReqVO reqVO) {
        ContractDO contract = validateContractExists(reqVO.getId());
        // 仅审核中可审核
        if (!isStatus(contract.getStatus(), ContractStatusEnum.AUDITING)) {
            throw exception(CONTRACT_AUDIT_STATUS_ERROR);
        }
        LocalDateTime auditTime = LocalDateTime.now();
        Long auditUserId = SecurityFrameworkUtils.getLoginUserId();
        if (Boolean.TRUE.equals(reqVO.getApproved())) {
            // 审核通过：合同生效并生成账单
            effective(contract, auditUserId, auditTime);
        } else {
            if (StrUtil.isBlank(reqVO.getRejectReason())) {
                throw exception(CONTRACT_REJECT_REASON_REQUIRED);
            }
            ContractDO updateObj = new ContractDO();
            updateObj.setId(contract.getId());
            updateObj.setStatus(ContractStatusEnum.REJECTED.getStatus());
            updateObj.setAuditUserId(auditUserId);
            updateObj.setAuditTime(auditTime);
            updateObj.setRejectReason(reqVO.getRejectReason());
            busContractMapper.updateById(updateObj);
        }
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void voidContract(Long id) {
        ContractDO contract = validateContractExists(id);
        if (!isStatus(contract.getStatus(), ContractStatusEnum.EFFECTIVE)) {
            throw exception(CONTRACT_STATUS_NOT_ALLOWED);
        }
        // 先处理账单，存在已支付账单时中断
        cancelBills(contract);
        ContractDO updateObj = new ContractDO();
        updateObj.setId(id);
        updateObj.setStatus(ContractStatusEnum.VOIDED.getStatus());
        busContractMapper.updateById(updateObj);
        rollbackRoom(contract);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void terminateContract(Long id) {
        ContractDO contract = validateContractExists(id);
        if (!isStatus(contract.getStatus(), ContractStatusEnum.EFFECTIVE)) {
            throw exception(CONTRACT_STATUS_NOT_ALLOWED);
        }
        cancelBills(contract);
        ContractDO updateObj = new ContractDO();
        updateObj.setId(id);
        updateObj.setStatus(ContractStatusEnum.TERMINATED.getStatus());
        busContractMapper.updateById(updateObj);
        rollbackRoom(contract);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void expireContract(Long id) {
        ContractDO contract = validateContractExists(id);
        if (!isStatus(contract.getStatus(), ContractStatusEnum.EFFECTIVE)) {
            throw exception(CONTRACT_STATUS_NOT_ALLOWED);
        }
        // 到期不改动账单
        ContractDO updateObj = new ContractDO();
        updateObj.setId(id);
        updateObj.setStatus(ContractStatusEnum.EXPIRED.getStatus());
        busContractMapper.updateById(updateObj);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public Long renewContract(Long id) {
        ContractDO source = validateContractExists(id);
        // 复制合同内容，重置为草稿并生成新编号
        ContractDO copy = BeanUtils.toBean(source, ContractDO.class);
        copy.setId(null);
        copy.setContractNo(null);
        copy.setStatus(ContractStatusEnum.DRAFT.getStatus());
        copy.setAuditUserId(null);
        copy.setAuditTime(null);
        copy.setRejectReason(null);
        copy.setCreator(null);
        copy.setCreateTime(null);
        copy.setUpdater(null);
        copy.setUpdateTime(null);
        copy.setVillageId(null);
        copy.setVillageName(null);
        copy.setRoomName(null);
        copy.setCustomerName(null);
        insertWithContractNo(copy);
        return copy.getId();
    }

    /**
     * 合同生效：校验房间占用、幂等生成账单、更新房间租期
     */
    private void effective(ContractDO contract, Long auditUserId, LocalDateTime auditTime) {
        RoomDO room = roomMapper.selectById(contract.getRoomId());
        if (room == null) {
            throw exception(ROOM_NOT_EXISTS);
        }
        // 房间冲突复查（排除自身）
        Long conflict = busContractMapper.selectCountByRoomIdAndStatusIn(
                contract.getRoomId(), OCCUPY_STATUSES, contract.getId());
        if (conflict != null && conflict > 0) {
            throw exception(CONTRACT_ROOM_OCCUPIED);
        }
        // 幂等：已生成过账单则跳过
        Long billCount = billMapper.selectCountByContractId(contract.getId());
        if (billCount == null || billCount == 0) {
            generateBills(contract, room);
        }
        // 更新合同状态
        ContractDO updateObj = new ContractDO();
        updateObj.setId(contract.getId());
        updateObj.setStatus(ContractStatusEnum.EFFECTIVE.getStatus());
        updateObj.setAuditUserId(auditUserId);
        updateObj.setAuditTime(auditTime);
        updateObj.setRejectReason("");
        busContractMapper.updateById(updateObj);
        // 更新房间状态与租期
        RoomDO roomUpdate = new RoomDO();
        roomUpdate.setId(room.getId());
        roomUpdate.setRoomStatus(ROOM_STATUS_RENTED);
        roomUpdate.setContractCount((room.getContractCount() == null ? 0 : room.getContractCount()) + 1);
        if (contract.getStartDate() != null) {
            roomUpdate.setLeaseStart(contract.getStartDate().atStartOfDay());
        }
        if (contract.getEndDate() != null) {
            roomUpdate.setLeaseEnd(contract.getEndDate().atTime(23, 59, 59));
        }
        roomUpdate.setInvitationStatus(0);
        roomMapper.updateById(roomUpdate);
    }

    /**
     * 按合同账单明细逐行生成未支付账单
     */
    private void generateBills(ContractDO contract, RoomDO room) {
        List<ContractBillItem> items = contract.getBillJson();
        if (CollUtil.isEmpty(items)) {
            return;
        }
        for (ContractBillItem item : items) {
            if (item == null || item.getFeeCategoryId() == null) {
                continue;
            }
            BillSaveReqVO bill = new BillSaveReqVO();
            bill.setOrgId(contract.getOrgId());
            bill.setVillageId(room.getVillageId());
            bill.setContractId(contract.getId());
            bill.setRoomId(contract.getRoomId());
            bill.setCustomerId(contract.getCustomerId());
            bill.setFeeCategoryId(item.getFeeCategoryId());
            bill.setBillStartDate(item.getBillStartDate());
            bill.setBillEndDate(item.getBillEndDate());
            bill.setPayDate(item.getPayDate());
            bill.setTaxRule(item.getTaxRule() == null ? BillDO.TAX_RULE_WITH_TAX : item.getTaxRule());
            bill.setTaxRate(item.getTaxRate() == null ? BigDecimal.ZERO : item.getTaxRate());
            bill.setAmountWithTax(item.getAmountWithTax());
            bill.setAmountWithoutTax(item.getAmountWithoutTax());
            bill.setStatus(BillDO.STATUS_UNPAID);
            bill.setRemark(item.getRemark());
            billService.createBill(bill);
        }
    }

    /**
     * 作废/退租时处理未支付账单；存在已支付账单则拒绝操作
     */
    private void cancelBills(ContractDO contract) {
        List<BillDO> bills = billMapper.selectListByContractId(contract.getId());
        if (CollUtil.isEmpty(bills)) {
            return;
        }
        boolean hasPaid = bills.stream().anyMatch(bill -> BillDO.STATUS_PAID.equals(bill.getStatus()));
        if (hasPaid) {
            throw exception(CONTRACT_BILL_PAID_EXISTS);
        }
        for (BillDO bill : bills) {
            if (!BillDO.STATUS_UNPAID.equals(bill.getStatus())) {
                continue;
            }
            BillDO updateObj = new BillDO();
            updateObj.setId(bill.getId());
            updateObj.setStatus(BillDO.STATUS_VOIDED);
            billMapper.updateById(updateObj);
        }
    }

    /**
     * 回滚房间状态；若房间仍有其他审核中/生效合同则不动
     */
    private void rollbackRoom(ContractDO contract) {
        Long others = busContractMapper.selectCountByRoomIdAndStatusIn(
                contract.getRoomId(), OCCUPY_STATUSES, contract.getId());
        if (others != null && others > 0) {
            return;
        }
        RoomDO room = roomMapper.selectById(contract.getRoomId());
        if (room == null) {
            return;
        }
        RoomDO updateObj = new RoomDO();
        updateObj.setId(room.getId());
        updateObj.setRoomStatus(ROOM_STATUS_VACANT);
        int count = room.getContractCount() == null ? 0 : room.getContractCount();
        updateObj.setContractCount(Math.max(0, count - 1));
        roomMapper.updateById(updateObj);
    }

    /**
     * 改为已到期（单条）
     */
    private void expireIfNecessary(ContractDO contract) {
        if (!isStatus(contract.getStatus(), ContractStatusEnum.EFFECTIVE)) {
            return;
        }
        if (contract.getEndDate() == null || !contract.getEndDate().isBefore(LocalDate.now())) {
            return;
        }
        ContractDO updateObj = new ContractDO();
        updateObj.setId(contract.getId());
        updateObj.setStatus(ContractStatusEnum.EXPIRED.getStatus());
        busContractMapper.updateById(updateObj);
        contract.setStatus(ContractStatusEnum.EXPIRED.getStatus());
    }

    /**
     * 生成合同编号：HT + yyyyMMdd + 4 位流水
     */
    private String generateContractNo() {
        String prefix = CONTRACT_NO_PREFIX + LocalDate.now().format(DATE_NO_FORMAT);
        Long count = busContractMapper.selectCount(new LambdaQueryWrapper<ContractDO>()
                .likeRight(ContractDO::getContractNo, prefix));
        long seq = (count == null ? 0 : count % 9999) + 1;
        return prefix + String.format("%04d", seq);
    }

    /**
     * 编号冲突时按偏移量顺延
     */
    private String increaseContractNo(String baseNo, int offset) {
        if (offset == 0) {
            return baseNo;
        }
        String prefix = baseNo.substring(0, baseNo.length() - 4);
        int seq = Integer.parseInt(baseNo.substring(baseNo.length() - 4)) + offset;
        if (seq > 9999) {
            seq = seq % 10000 + 1;
        }
        return prefix + String.format("%04d", seq);
    }

    /**
     * 插入合同，编号唯一索引冲突时重试
     */
    private void insertWithContractNo(ContractDO contract) {
        String baseNo = generateContractNo();
        for (int attempt = 0; attempt < 3; attempt++) {
            contract.setContractNo(increaseContractNo(baseNo, attempt));
            try {
                busContractMapper.insert(contract);
                return;
            } catch (DuplicateKeyException ex) {
                // 编号冲突，清空主键与审计字段后重试
                contract.setId(null);
                contract.setCreateTime(null);
                contract.setUpdateTime(null);
            }
        }
        throw exception(CONTRACT_NO_GENERATE_FAILED);
    }

    private ContractDO validateContractExists(Long id) {
        ContractDO contract = busContractMapper.selectById(id);
        if (contract == null) {
            throw exception(CONTRACT_NOT_EXISTS);
        }
        return contract;
    }

    private void validateRoomAndCustomer(Long roomId, Long customerId) {
        if (roomMapper.selectById(roomId) == null) {
            throw exception(ROOM_NOT_EXISTS);
        }
        if (customerMapper.selectById(customerId) == null) {
            throw exception(CUSTOMER_NOT_EXISTS);
        }
    }

    private void validateDateRange(LocalDate startDate, LocalDate endDate) {
        if (startDate != null && endDate != null && startDate.isAfter(endDate)) {
            throw exception(CONTRACT_DATE_RANGE_INVALID);
        }
    }

    private boolean isStatus(String status, ContractStatusEnum... allowed) {
        return Arrays.stream(allowed).anyMatch(item -> item.getStatus().equals(status));
    }

    /**
     * 批量回填项目、房间、客户名称（表内只存 id）
     */
    private void fillNames(List<ContractDO> contracts) {
        if (CollUtil.isEmpty(contracts)) {
            return;
        }
        Set<Long> roomIds = contracts.stream().map(ContractDO::getRoomId)
                .filter(Objects::nonNull).collect(Collectors.toSet());
        Map<Long, RoomDO> roomMap = roomIds.isEmpty() ? Collections.emptyMap()
                : roomMapper.selectBatchIds(roomIds).stream()
                        .collect(Collectors.toMap(RoomDO::getId, room -> room, (a, b) -> a));
        Set<Long> villageIds = roomMap.values().stream().map(RoomDO::getVillageId)
                .filter(Objects::nonNull).collect(Collectors.toSet());
        Map<Long, String> villageNameMap = villageIds.isEmpty() ? Collections.emptyMap()
                : villageMapper.selectBatchIds(villageIds).stream()
                        .filter(village -> village.getName() != null)
                        .collect(Collectors.toMap(VillageDO::getId, VillageDO::getName));
        Set<Long> customerIds = contracts.stream().map(ContractDO::getCustomerId)
                .filter(Objects::nonNull).collect(Collectors.toSet());
        Map<Long, String> customerNameMap = customerIds.isEmpty() ? Collections.emptyMap()
                : customerMapper.selectBatchIds(customerIds).stream()
                        .filter(customer -> customer.getName() != null)
                        .collect(Collectors.toMap(BusCustomerDO::getId, BusCustomerDO::getName));
        for (ContractDO contract : contracts) {
            RoomDO room = roomMap.get(contract.getRoomId());
            if (room != null) {
                contract.setRoomName(room.getRoomName());
                contract.setVillageId(room.getVillageId());
                contract.setVillageName(villageNameMap.get(room.getVillageId()));
            }
            contract.setCustomerName(customerNameMap.get(contract.getCustomerId()));
        }
    }

}
