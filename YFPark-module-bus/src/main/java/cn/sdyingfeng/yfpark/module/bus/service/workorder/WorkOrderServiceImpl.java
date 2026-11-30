/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.service.workorder;

import cn.hutool.core.collection.CollUtil;
import cn.hutool.core.util.StrUtil;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.framework.security.core.util.SecurityFrameworkUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.workorder.vo.WorkOrderActionReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.workorder.vo.WorkOrderPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.workorder.vo.WorkOrderRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.workorder.vo.WorkOrderSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.BuildDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.RoomDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.VillageDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.customer.BusCustomerDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.workorder.WorkOrderDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.workorder.WorkOrderLogDO;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.customer.BusCustomerMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.BuildMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.RoomMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.VillageMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.workorder.BusWorkOrderLogMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.workorder.BusWorkOrderMapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.validation.annotation.Validated;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;

import static cn.sdyingfeng.yfpark.framework.common.exception.util.ServiceExceptionUtil.exception;
import static cn.sdyingfeng.yfpark.module.bus.enums.ErrorCodeConstants.*;

/**
 * 报事报修工单 Service 实现类
 */
@Service
@Validated
public class WorkOrderServiceImpl implements WorkOrderService {

    /** 工单状态 */
    private static final int STATUS_SUBMITTED = 0; // 已提交
    private static final int STATUS_DISPATCHED = 1; // 已派单
    private static final int STATUS_ACCEPTED = 2; // 已接单
    private static final int STATUS_PROCESSING = 3; // 处理中
    private static final int STATUS_FINISHED = 4; // 处理完成
    private static final int STATUS_CLOSED = 5; // 验收关闭
    private static final int STATUS_REJECTED = 6; // 已驳回
    private static final int STATUS_CANCELED = 7; // 已取消

    /** 操作动作 */
    private static final int ACTION_SUBMIT = 1;
    private static final int ACTION_DISPATCH = 2;
    private static final int ACTION_ACCEPT = 3;
    private static final int ACTION_START = 4;
    private static final int ACTION_FINISH = 5;
    private static final int ACTION_CLOSE = 6;
    private static final int ACTION_EVALUATE = 7;
    private static final int ACTION_REJECT = 8;
    private static final int ACTION_CANCEL = 9;

    @Resource
    private BusWorkOrderMapper busWorkOrderMapper;
    @Resource
    private BusWorkOrderLogMapper busWorkOrderLogMapper;
    @Resource
    private VillageMapper villageMapper;
    @Resource
    private BuildMapper buildMapper;
    @Resource
    private RoomMapper roomMapper;
    @Resource
    private BusCustomerMapper busCustomerMapper;

    @Override
    @Transactional(rollbackFor = Exception.class)
    public Long createWorkOrder(WorkOrderSaveReqVO createReqVO) {
        WorkOrderDO workOrder = BeanUtils.toBean(createReqVO, WorkOrderDO.class);
        // 按客户回填企业名称
        fillCustomerName(workOrder);
        // 后台新增默认状态，记录提交时间
        workOrder.setStatus(STATUS_SUBMITTED);
        workOrder.setSubmitTime(LocalDateTime.now());
        workOrder.setOrderNo(generateOrderNo());
        busWorkOrderMapper.insert(workOrder);
        addLog(workOrder.getId(), ACTION_SUBMIT, null, STATUS_SUBMITTED, null);
        return workOrder.getId();
    }

    @Override
    public void updateWorkOrder(WorkOrderSaveReqVO updateReqVO) {
        WorkOrderDO workOrder = validateWorkOrderExists(updateReqVO.getId());
        // 仅“已提交”状态允许编辑
        if (!Objects.equals(workOrder.getStatus(), STATUS_SUBMITTED)) {
            throw exception(WORK_ORDER_UPDATE_NOT_ALLOWED);
        }
        WorkOrderDO updateObj = BeanUtils.toBean(updateReqVO, WorkOrderDO.class);
        // 按客户回填企业名称
        fillCustomerName(updateObj);
        updateObj.setId(null); // 避免主键进入 SET 子句
        // 条件更新，防止并发修改非“已提交”工单
        int rows = busWorkOrderMapper.update(updateObj, new LambdaUpdateWrapper<WorkOrderDO>()
                .eq(WorkOrderDO::getId, updateReqVO.getId())
                .eq(WorkOrderDO::getStatus, STATUS_SUBMITTED));
        if (rows == 0) {
            throw exception(WORK_ORDER_STATUS_CHANGED);
        }
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void deleteWorkOrder(Long id) {
        validateWorkOrderExists(id);
        busWorkOrderMapper.deleteById(id);
        // 同步逻辑删除流转日志，避免残留数据
        busWorkOrderLogMapper.delete(new LambdaQueryWrapperX<WorkOrderLogDO>()
                .eq(WorkOrderLogDO::getWorkOrderId, id));
    }

    @Override
    public WorkOrderDO getWorkOrder(Long id) {
        return validateWorkOrderExists(id);
    }

    @Override
    public PageResult<WorkOrderDO> getWorkOrderPage(WorkOrderPageReqVO pageReqVO) {
        return busWorkOrderMapper.selectPage(pageReqVO);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void dispatchWorkOrder(WorkOrderActionReqVO reqVO) {
        if (reqVO.getHandlerId() == null) {
            throw exception(WORK_ORDER_HANDLER_REQUIRED);
        }
        WorkOrderDO workOrder = validateWorkOrderExists(reqVO.getId());
        validateStatus(workOrder, STATUS_SUBMITTED);
        WorkOrderDO updateObj = new WorkOrderDO();
        updateObj.setHandlerId(reqVO.getHandlerId());
        updateObj.setHandlerName(reqVO.getHandlerName());
        updateObj.setDispatchTime(LocalDateTime.now());
        updateStatus(workOrder, updateObj, STATUS_DISPATCHED, ACTION_DISPATCH, reqVO.getRemark());
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void acceptWorkOrder(WorkOrderActionReqVO reqVO) {
        WorkOrderDO workOrder = validateWorkOrderExists(reqVO.getId());
        validateStatus(workOrder, STATUS_DISPATCHED);
        WorkOrderDO updateObj = new WorkOrderDO();
        updateObj.setAcceptTime(LocalDateTime.now());
        updateStatus(workOrder, updateObj, STATUS_ACCEPTED, ACTION_ACCEPT, reqVO.getRemark());
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void startWorkOrder(WorkOrderActionReqVO reqVO) {
        WorkOrderDO workOrder = validateWorkOrderExists(reqVO.getId());
        validateStatus(workOrder, STATUS_ACCEPTED);
        WorkOrderDO updateObj = new WorkOrderDO();
        updateObj.setStartTime(LocalDateTime.now());
        updateStatus(workOrder, updateObj, STATUS_PROCESSING, ACTION_START, reqVO.getRemark());
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void finishWorkOrder(WorkOrderActionReqVO reqVO) {
        WorkOrderDO workOrder = validateWorkOrderExists(reqVO.getId());
        validateStatus(workOrder, STATUS_PROCESSING);
        WorkOrderDO updateObj = new WorkOrderDO();
        updateObj.setFinishTime(LocalDateTime.now());
        updateStatus(workOrder, updateObj, STATUS_FINISHED, ACTION_FINISH, reqVO.getRemark());
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void closeWorkOrder(WorkOrderActionReqVO reqVO) {
        WorkOrderDO workOrder = validateWorkOrderExists(reqVO.getId());
        validateStatus(workOrder, STATUS_FINISHED);
        WorkOrderDO updateObj = new WorkOrderDO();
        updateObj.setCloseTime(LocalDateTime.now());
        updateStatus(workOrder, updateObj, STATUS_CLOSED, ACTION_CLOSE, reqVO.getRemark());
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void cancelWorkOrder(WorkOrderActionReqVO reqVO) {
        WorkOrderDO workOrder = validateWorkOrderExists(reqVO.getId());
        // 处理中及之后的状态不允许取消
        validateStatus(workOrder, STATUS_SUBMITTED, STATUS_DISPATCHED, STATUS_ACCEPTED);
        WorkOrderDO updateObj = new WorkOrderDO();
        updateObj.setCancelTime(LocalDateTime.now());
        updateStatus(workOrder, updateObj, STATUS_CANCELED, ACTION_CANCEL, reqVO.getRemark());
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void rejectWorkOrder(WorkOrderActionReqVO reqVO) {
        WorkOrderDO workOrder = validateWorkOrderExists(reqVO.getId());
        validateStatus(workOrder, STATUS_DISPATCHED, STATUS_ACCEPTED, STATUS_PROCESSING);
        WorkOrderDO updateObj = new WorkOrderDO();
        updateStatus(workOrder, updateObj, STATUS_REJECTED, ACTION_REJECT, reqVO.getRemark());
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void evaluateWorkOrder(WorkOrderActionReqVO reqVO) {
        if (reqVO.getRating() == null) {
            throw exception(WORK_ORDER_RATING_REQUIRED);
        }
        WorkOrderDO workOrder = validateWorkOrderExists(reqVO.getId());
        validateStatus(workOrder, STATUS_FINISHED, STATUS_CLOSED);
        if (workOrder.getRating() != null) {
            throw exception(WORK_ORDER_EVALUATED);
        }
        WorkOrderDO updateObj = new WorkOrderDO();
        updateObj.setRating(reqVO.getRating());
        updateObj.setEvaluateComment(reqVO.getEvaluateComment());
        updateObj.setEvaluateTime(LocalDateTime.now());
        updateObj.setEvaluatorId(SecurityFrameworkUtils.getLoginUserId());
        // 评价后统一进入验收关闭，并加 rating 为空条件防止重复评价
        int rows = busWorkOrderMapper.update(updateObj, new LambdaUpdateWrapper<WorkOrderDO>()
                .eq(WorkOrderDO::getId, workOrder.getId())
                .eq(WorkOrderDO::getStatus, workOrder.getStatus())
                .isNull(WorkOrderDO::getRating)
                .set(WorkOrderDO::getStatus, STATUS_CLOSED));
        if (rows == 0) {
            throw exception(WORK_ORDER_STATUS_CHANGED);
        }
        addLog(workOrder.getId(), ACTION_EVALUATE, workOrder.getStatus(), STATUS_CLOSED, reqVO.getRemark());
    }

    @Override
    public List<WorkOrderLogDO> getWorkOrderLogList(Long workOrderId) {
        // 工单不存在时抛业务异常，避免返回空列表
        validateWorkOrderExists(workOrderId);
        return busWorkOrderLogMapper.selectListByWorkOrderId(workOrderId);
    }

    @Override
    public void fillWorkOrderNames(List<WorkOrderRespVO> list) {
        if (CollUtil.isEmpty(list)) {
            return;
        }
        Set<Long> villageIds = list.stream().map(WorkOrderRespVO::getVillageId).filter(Objects::nonNull).collect(Collectors.toSet());
        Set<Long> buildIds = list.stream().map(WorkOrderRespVO::getBuildId).filter(Objects::nonNull).collect(Collectors.toSet());
        Set<Long> roomIds = list.stream().map(WorkOrderRespVO::getRoomId).filter(Objects::nonNull).collect(Collectors.toSet());
        Map<Long, String> villageNameMap = CollUtil.isEmpty(villageIds) ? Collections.emptyMap()
                : villageMapper.selectBatchIds(villageIds).stream()
                .filter(v -> StrUtil.isNotBlank(v.getName()))
                .collect(Collectors.toMap(VillageDO::getId, VillageDO::getName, (a, b) -> a));
        Map<Long, String> buildNameMap = CollUtil.isEmpty(buildIds) ? Collections.emptyMap()
                : buildMapper.selectBatchIds(buildIds).stream()
                .filter(b -> StrUtil.isNotBlank(b.getBuildName()))
                .collect(Collectors.toMap(BuildDO::getId, BuildDO::getBuildName, (a, b) -> a));
        Map<Long, String> roomNameMap = CollUtil.isEmpty(roomIds) ? Collections.emptyMap()
                : roomMapper.selectBatchIds(roomIds).stream()
                .filter(r -> StrUtil.isNotBlank(r.getRoomName()))
                .collect(Collectors.toMap(RoomDO::getId, RoomDO::getRoomName, (a, b) -> a));
        list.forEach(vo -> {
            vo.setVillageName(villageNameMap.get(vo.getVillageId()));
            vo.setBuildName(buildNameMap.get(vo.getBuildId()));
            vo.setRoomName(roomNameMap.get(vo.getRoomId()));
        });
    }

    /**
     * 按“原状态”条件更新，防止并发重复流转，同时写入流转日志
     */
    private void updateStatus(WorkOrderDO workOrder, WorkOrderDO updateObj, int toStatus,
                              int action, String remark) {
        int rows = busWorkOrderMapper.update(updateObj, new LambdaUpdateWrapper<WorkOrderDO>()
                .eq(WorkOrderDO::getId, workOrder.getId())
                .eq(WorkOrderDO::getStatus, workOrder.getStatus())
                .set(WorkOrderDO::getStatus, toStatus));
        if (rows == 0) {
            throw exception(WORK_ORDER_STATUS_CHANGED);
        }
        addLog(workOrder.getId(), action, workOrder.getStatus(), toStatus, remark);
    }

    /**
     * 写入流转日志
     */
    private void addLog(Long workOrderId, int action, Integer fromStatus, Integer toStatus, String remark) {
        WorkOrderLogDO log = WorkOrderLogDO.builder()
                .workOrderId(workOrderId)
                .action(action)
                .fromStatus(fromStatus)
                .toStatus(toStatus)
                .operatorId(SecurityFrameworkUtils.getLoginUserId())
                .operatorName(SecurityFrameworkUtils.getLoginUserNickname())
                .remark(remark)
                .build();
        busWorkOrderLogMapper.insert(log);
    }

    /**
     * 根据企业id回填企业名称（未选企业时跳过）
     */
    private void fillCustomerName(WorkOrderDO workOrder) {
        if (workOrder.getCustomerId() == null) {
            return;
        }
        BusCustomerDO customer = busCustomerMapper.selectById(workOrder.getCustomerId());
        workOrder.setCustomerName(customer == null ? null : customer.getName());
    }

    private WorkOrderDO validateWorkOrderExists(Long id) {
        WorkOrderDO workOrder = id == null ? null : busWorkOrderMapper.selectById(id);
        if (workOrder == null) {
            throw exception(WORK_ORDER_NOT_EXISTS);
        }
        return workOrder;
    }

    /**
     * 校验当前状态是否在允许范围内
     */
    private void validateStatus(WorkOrderDO workOrder, Integer... allowedStatuses) {
        for (Integer allowed : allowedStatuses) {
            if (Objects.equals(workOrder.getStatus(), allowed)) {
                return;
            }
        }
        throw exception(WORK_ORDER_STATUS_NOT_ALLOWED);
    }

    /**
     * 生成工单编号：WO + yyyyMMdd + 4位流水（一次查询取当日最大号，避免循环统计）
     */
    private String generateOrderNo() {
        String prefix = "WO" + LocalDate.now().format(DateTimeFormatter.ofPattern("yyyyMMdd"));
        String latestOrderNo = busWorkOrderMapper.selectLatestOrderNo(prefix);
        long seq = 1L;
        if (StrUtil.isNotBlank(latestOrderNo) && latestOrderNo.length() > prefix.length()) {
            try {
                seq = Long.parseLong(latestOrderNo.substring(prefix.length())) + 1;
            } catch (NumberFormatException ignored) {
                // 历史编号格式异常时从 1 开始
            }
        }
        // 少量查重，兜底并发与历史乱序数据
        for (int i = 0; i < 100; i++, seq++) {
            String orderNo = prefix + String.format("%04d", seq);
            Long exists = busWorkOrderMapper.selectCount(new LambdaQueryWrapperX<WorkOrderDO>()
                    .eq(WorkOrderDO::getOrderNo, orderNo));
            if (exists == null || exists == 0) {
                return orderNo;
            }
        }
        throw exception(WORK_ORDER_NO_GENERATE_FAILED);
    }
}
