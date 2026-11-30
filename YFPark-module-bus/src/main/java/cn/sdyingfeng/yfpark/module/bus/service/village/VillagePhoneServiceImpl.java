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

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.VillagePhonePageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.VillagePhoneSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.VillagePhoneDO;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.VillagePhoneMapper;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;
import org.springframework.validation.annotation.Validated;

import static cn.sdyingfeng.yfpark.framework.common.exception.util.ServiceExceptionUtil.exception;
import static cn.sdyingfeng.yfpark.module.bus.enums.ErrorCodeConstants.VILLAGE_PHONE_NOT_EXISTS;

/**
 * 项目电话 Service 实现类
 */
@Service
@Validated
public class VillagePhoneServiceImpl implements VillagePhoneService {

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
    public Long createVillagePhone(VillagePhoneSaveReqVO createReqVO) {
        // 插入
        VillagePhoneDO villagePhone = BeanUtils.toBean(createReqVO, VillagePhoneDO.class);
        villagePhoneMapper.insert(villagePhone);
        // 返回
        return villagePhone.getId();
    }

    /**
     * 
     * @param updateReqVO 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public void updateVillagePhone(VillagePhoneSaveReqVO updateReqVO) {
        // 校验存在
        validateVillagePhoneExists(updateReqVO.getId());
        // 更新
        VillagePhoneDO updateObj = BeanUtils.toBean(updateReqVO, VillagePhoneDO.class);
        villagePhoneMapper.updateById(updateObj);
    }

    /**
     * 
     * @param id 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public void deleteVillagePhone(Long id) {
        // 校验存在
        validateVillagePhoneExists(id);
        // 删除
        villagePhoneMapper.deleteById(id);
    }

    /**
     * 
     * @param id 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    private void validateVillagePhoneExists(Long id) {
        if (villagePhoneMapper.selectById(id) == null) {
            throw exception(VILLAGE_PHONE_NOT_EXISTS);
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
    public VillagePhoneDO getVillagePhone(Long id) {
        return villagePhoneMapper.selectById(id);
    }

    /**
     * 
     * @param pageReqVO 
     * @return 
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public PageResult<VillagePhoneDO> getVillagePhonePage(VillagePhonePageReqVO pageReqVO) {
        return villagePhoneMapper.selectPage(pageReqVO);
    }

}
