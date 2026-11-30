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

import cn.hutool.core.collection.CollUtil;
import cn.hutool.core.util.StrUtil;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.customer.vo.BusCustomerPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.customer.vo.BusCustomerRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.customer.vo.BusCustomerSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.customer.BusCustomerDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.VillageDO;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.customer.BusCustomerMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.VillageMapper;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;
import org.springframework.validation.annotation.Validated;

import java.util.*;
import java.util.stream.Collectors;

import static cn.sdyingfeng.yfpark.framework.common.exception.util.ServiceExceptionUtil.exception;
import static cn.sdyingfeng.yfpark.module.bus.enums.ErrorCodeConstants.CUSTOMER_NOT_EXISTS;

/**
 * 客户（企业）信息 Service 实现类
 */
@Service
@Validated
public class BusCustomerServiceImpl implements BusCustomerService {

    @Resource
    private BusCustomerMapper busCustomerMapper;
    @Resource
    private VillageMapper villageMapper;

    @Override
    public Long createBusCustomer(BusCustomerSaveReqVO createReqVO) {
        BusCustomerDO customer = BeanUtils.toBean(createReqVO, BusCustomerDO.class);
        // 默认启用
        if (customer.getStatus() == null) {
            customer.setStatus(0);
        }
        busCustomerMapper.insert(customer);
        return customer.getId();
    }

    @Override
    public void updateBusCustomer(BusCustomerSaveReqVO updateReqVO) {
        validateCustomerExists(updateReqVO.getId());
        BusCustomerDO updateObj = BeanUtils.toBean(updateReqVO, BusCustomerDO.class);
        busCustomerMapper.updateById(updateObj);
    }

    @Override
    public void deleteBusCustomer(Long id) {
        validateCustomerExists(id);
        busCustomerMapper.deleteById(id);
    }

    @Override
    public BusCustomerDO getBusCustomer(Long id) {
        return validateCustomerExists(id);
    }

    @Override
    public PageResult<BusCustomerDO> getBusCustomerPage(BusCustomerPageReqVO pageReqVO) {
        return busCustomerMapper.selectPage(pageReqVO);
    }

    @Override
    public List<BusCustomerDO> getCustomerSimpleList(Long villageId) {
        // 仅查询启用状态的客户，供工单等下拉选择
        return busCustomerMapper.selectList(new LambdaQueryWrapperX<BusCustomerDO>()
                .eq(BusCustomerDO::getStatus, 0)
                .eqIfPresent(BusCustomerDO::getVillageId, villageId)
                .orderByDesc(BusCustomerDO::getId));
    }

    @Override
    public void fillVillageNames(List<BusCustomerRespVO> list) {
        if (CollUtil.isEmpty(list)) {
            return;
        }
        Set<Long> villageIds = list.stream().map(BusCustomerRespVO::getVillageId)
                .filter(Objects::nonNull).collect(Collectors.toSet());
        Map<Long, String> villageNameMap = CollUtil.isEmpty(villageIds) ? Collections.emptyMap()
                : villageMapper.selectBatchIds(villageIds).stream()
                .filter(v -> StrUtil.isNotBlank(v.getName()))
                .collect(Collectors.toMap(VillageDO::getId, VillageDO::getName, (a, b) -> a));
        list.forEach(vo -> vo.setVillageName(villageNameMap.get(vo.getVillageId())));
    }

    /**
     * 校验客户是否存在
     */
    private BusCustomerDO validateCustomerExists(Long id) {
        BusCustomerDO customer = busCustomerMapper.selectById(id);
        if (customer == null) {
            throw exception(CUSTOMER_NOT_EXISTS);
        }
        return customer;
    }
}
