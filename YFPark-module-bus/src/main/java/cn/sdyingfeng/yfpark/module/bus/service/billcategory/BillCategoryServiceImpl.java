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

import cn.hutool.core.util.ObjectUtil;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.billcategory.vo.BillCategoryListReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.billcategory.vo.BillCategorySaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.billcategory.BillCategoryDO;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.billcategory.BillCategoryMapper;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;
import org.springframework.validation.annotation.Validated;

import java.util.Comparator;
import java.util.List;
import java.util.Objects;

import static cn.sdyingfeng.yfpark.framework.common.exception.util.ServiceExceptionUtil.exception;
import static cn.sdyingfeng.yfpark.module.bus.enums.ErrorCodeConstants.*;

/**
 * 账单类型 Service 实现类
 */
@Service
@Validated
public class BillCategoryServiceImpl implements BillCategoryService {

    @Resource
    private BillCategoryMapper billCategoryMapper;

    @Override
    public Long createBillCategory(BillCategorySaveReqVO createReqVO) {
        if (createReqVO.getParentId() == null) {
            createReqVO.setParentId(BillCategoryDO.PARENT_ID_ROOT);
        }
        // 校验编码唯一性
        validateCodeUnique(null, createReqVO.getCode());
        // 校验父级类型的有效性
        validateParentBillCategory(null, createReqVO.getParentId());

        // 插入账单类型
        BillCategoryDO billCategory = BeanUtils.toBean(createReqVO, BillCategoryDO.class);
        billCategoryMapper.insert(billCategory);
        return billCategory.getId();
    }

    @Override
    public void updateBillCategory(BillCategorySaveReqVO updateReqVO) {
        if (updateReqVO.getParentId() == null) {
            updateReqVO.setParentId(BillCategoryDO.PARENT_ID_ROOT);
        }
        // 校验自己存在
        validateBillCategoryExists(updateReqVO.getId());
        // 校验编码唯一性
        validateCodeUnique(updateReqVO.getId(), updateReqVO.getCode());
        // 校验父级类型的有效性
        validateParentBillCategory(updateReqVO.getId(), updateReqVO.getParentId());

        // 更新账单类型
        BillCategoryDO updateObj = BeanUtils.toBean(updateReqVO, BillCategoryDO.class);
        billCategoryMapper.updateById(updateObj);
    }

    @Override
    public void deleteBillCategory(Long id) {
        // 校验存在
        validateBillCategoryExists(id);
        // 校验是否有子类型
        if (billCategoryMapper.selectCountByParentId(id) > 0) {
            throw exception(BILL_CATEGORY_EXITS_CHILDREN);
        }
        // 删除账单类型
        billCategoryMapper.deleteById(id);
    }

    private void validateBillCategoryExists(Long id) {
        if (billCategoryMapper.selectById(id) == null) {
            throw exception(BILL_CATEGORY_NOT_EXISTS);
        }
    }

    /**
     * 校验父级类型：不能自指、父级必须存在、上级链不能包含自己（防环路）
     */
    private void validateParentBillCategory(Long id, Long parentId) {
        if (parentId == null || BillCategoryDO.PARENT_ID_ROOT.equals(parentId)) {
            return;
        }
        // 1. 不能设置自己为父类型
        if (Objects.equals(id, parentId)) {
            throw exception(BILL_CATEGORY_PARENT_ERROR);
        }
        // 2. 父类型不存在
        BillCategoryDO parent = billCategoryMapper.selectById(parentId);
        if (parent == null) {
            throw exception(BILL_CATEGORY_PARENT_NOT_EXITS);
        }
        // 3. 递归校验上级链，如果上级链包含自己，则报错，避免形成环路
        if (id == null) { // id 为空，说明新增，不需要考虑环路
            return;
        }
        for (int i = 0; i < Short.MAX_VALUE; i++) {
            // 3.1 校验环路
            parentId = parent.getParentId();
            if (Objects.equals(id, parentId)) {
                throw exception(BILL_CATEGORY_PARENT_IS_CHILD);
            }
            // 3.2 继续递归下一级
            if (parentId == null || BillCategoryDO.PARENT_ID_ROOT.equals(parentId)) {
                break;
            }
            parent = billCategoryMapper.selectById(parentId);
            if (parent == null) {
                break;
            }
        }
    }

    /**
     * 校验编码全局唯一（排除自身 id）
     */
    private void validateCodeUnique(Long id, String code) {
        BillCategoryDO billCategory = billCategoryMapper.selectByCode(code);
        if (billCategory == null) {
            return;
        }
        // 如果 id 为空，说明不用比较是否为相同 id 的记录
        if (id == null) {
            throw exception(BILL_CATEGORY_CODE_DUPLICATE);
        }
        if (ObjectUtil.notEqual(billCategory.getId(), id)) {
            throw exception(BILL_CATEGORY_CODE_DUPLICATE);
        }
    }

    @Override
    public BillCategoryDO getBillCategory(Long id) {
        return billCategoryMapper.selectById(id);
    }

    @Override
    public List<BillCategoryDO> getBillCategoryList(BillCategoryListReqVO reqVO) {
        List<BillCategoryDO> list = billCategoryMapper.selectList(reqVO);
        list.sort(Comparator.comparing(BillCategoryDO::getSort));
        return list;
    }

}
