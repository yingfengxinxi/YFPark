/*
* +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.service.village;

import cn.hutool.core.collection.CollUtil;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.PhoneCategoryPageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.PhoneCategoryRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.PhoneCategorySaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.VillagePhoneRespVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.PhoneCategoryDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.VillagePhoneDO;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.PhoneCategoryMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.VillagePhoneMapper;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;
import org.springframework.validation.annotation.Validated;

import java.util.List;

import static cn.sdyingfeng.yfpark.framework.common.exception.util.ServiceExceptionUtil.exception;
import static cn.sdyingfeng.yfpark.module.bus.enums.ErrorCodeConstants.PHONE_CATEGORY_NOT_EXISTS;

/**
 * 项目电话类型 Service 实现类
 */
@Service
@Validated
public class PhoneCategoryServiceImpl implements PhoneCategoryService {

    @Resource
    private PhoneCategoryMapper phoneCategoryMapper;
    @Resource
    private VillagePhoneMapper villagePhoneMapper;

    /**
     * 
     * @param createReqVO 
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public Long createPhoneCategory(PhoneCategorySaveReqVO createReqVO) {
        // 插入
        PhoneCategoryDO phoneCategory = BeanUtils.toBean(createReqVO, PhoneCategoryDO.class);
        phoneCategoryMapper.insert(phoneCategory);
        // 返回
        return phoneCategory.getId();
    }

    /**
     * 
     * @param updateReqVO 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public void updatePhoneCategory(PhoneCategorySaveReqVO updateReqVO) {
        // 校验存在
        validatePhoneCategoryExists(updateReqVO.getId());
        // 更新
        PhoneCategoryDO updateObj = BeanUtils.toBean(updateReqVO, PhoneCategoryDO.class);
        phoneCategoryMapper.updateById(updateObj);
    }

    /**
     * 
     * @param id 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public void deletePhoneCategory(Long id) {
        // 校验存在
        validatePhoneCategoryExists(id);
        // 删除
        phoneCategoryMapper.deleteById(id);
    }

    /**
     * 
     * @param id 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    private void validatePhoneCategoryExists(Long id) {
        if (phoneCategoryMapper.selectById(id) == null) {
            throw exception(PHONE_CATEGORY_NOT_EXISTS);
        }
    }

    /**
     * 
     * @param id 
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public PhoneCategoryDO getPhoneCategory(Long id) {
        return phoneCategoryMapper.selectById(id);
    }

    /**
     * 
     * @param pageReqVO 
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public PageResult<PhoneCategoryDO> getPhoneCategoryPage(PhoneCategoryPageReqVO pageReqVO) {
        return phoneCategoryMapper.selectPage(pageReqVO);
    }

    /**
     * 
     * @param pageReqVO 
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public PageResult<PhoneCategoryRespVO> getPhoneCategoryVOPage(PhoneCategoryPageReqVO pageReqVO) {
        PageResult<PhoneCategoryDO> result = phoneCategoryMapper.selectPage( pageReqVO );
        List<PhoneCategoryDO> list = result.getList();
        if(CollUtil.isNotEmpty(list)){
            PageResult<PhoneCategoryRespVO> pageResult = BeanUtils.toBean( result, PhoneCategoryRespVO.class );
            for (PhoneCategoryRespVO respVO : pageResult.getList()) {
                List<VillagePhoneDO> villagePhoneDOS = villagePhoneMapper.selectList( new LambdaQueryWrapperX<VillagePhoneDO>().eq( VillagePhoneDO::getCatId, respVO.getId() ) );
                if(CollUtil.isNotEmpty(villagePhoneDOS)){
                    List<VillagePhoneRespVO> villagePhoneRespVOS = BeanUtils.toBean( villagePhoneDOS, VillagePhoneRespVO.class );
                    villagePhoneRespVOS.forEach( villagePhoneRespVO -> {villagePhoneRespVO.setPid( villagePhoneRespVO.getId() );villagePhoneRespVO.setId( null );} );
                    respVO.setVillagePhoneDOS( villagePhoneRespVOS );
                }
            }
            return pageResult;
        }
        return null;
    }
}
