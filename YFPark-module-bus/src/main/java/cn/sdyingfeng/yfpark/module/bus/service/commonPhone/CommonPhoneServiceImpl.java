/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.service.commonPhone;

import cn.sdyingfeng.yfpark.framework.common.exception.ServiceException;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.framework.datapermission.core.util.DataPermissionUtils;
import cn.sdyingfeng.yfpark.framework.mybatis.core.query.LambdaQueryWrapperX;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.commonPhone.vo.CommonPhonePageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.commonPhone.vo.CommonPhoneRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.commonPhone.vo.CommonPhoneSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.commonPhone.CommonPhoneDO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.village.VillageDO;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.commonPhone.CommonPhoneMapper;
import cn.sdyingfeng.yfpark.module.bus.dal.mysql.village.VillageMapper;
import cn.sdyingfeng.yfpark.module.bus.framework.utils.DataIsolationUtils;
import cn.hutool.core.util.StrUtil;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;
import org.springframework.validation.annotation.Validated;

import java.util.List;
import java.util.Map;

/**
 * 常用电话管理 Service 实现类
 */
@Service
@Validated
public class CommonPhoneServiceImpl implements CommonPhoneService {

    @Resource
    private CommonPhoneMapper Mapper;

    @Resource
    private VillageMapper villageMapper;

    /**
     * @param createReqVO
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public Long create(CommonPhoneSaveReqVO createReqVO) {
        isCheck(createReqVO);
        // 插入
        CommonPhoneDO commonPhoneDO = BeanUtils.toBean(createReqVO, CommonPhoneDO.class);
        Mapper.insert(commonPhoneDO);
        // 返回
        return commonPhoneDO.getId();
    }

    /**
     * @param updateReqVO
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public void update(CommonPhoneSaveReqVO updateReqVO) {
        isCheck(updateReqVO);
        // 更新
        CommonPhoneDO updateObj = BeanUtils.toBean(updateReqVO, CommonPhoneDO.class);
        Mapper.updateById(updateObj);
    }

    /**
     * @param commonPhoneSaveReqVO
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    private void isCheck(CommonPhoneSaveReqVO commonPhoneSaveReqVO) {
        List<String> villageIdList = List.of(commonPhoneSaveReqVO.getVillageIds().split(","));
        for (String villageId : villageIdList) {

            //查询园区下手机号在当前类型是否存在过
            LambdaQueryWrapperX<CommonPhoneDO> queryWrapper1 = new LambdaQueryWrapperX<>();

            queryWrapper1.eq(CommonPhoneDO::getPhone, commonPhoneSaveReqVO.getPhone());
            queryWrapper1.neIfPresent(CommonPhoneDO::getId, commonPhoneSaveReqVO.getId());
            queryWrapper1.apply("REGEXP_LIKE(village_ids, '(^|,)" + villageId + "($|,)')");
            boolean exists1 = Mapper.exists(queryWrapper1);
            if (exists1) {
                VillageDO villageDO = villageMapper.selectById(villageId);
                throw new ServiceException(501, "园区【" + villageDO.getName() + "】下已存在当前手机号,请勿重复添加");
            }
        }
    }

    /**
     * @param id
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public void delete(Long id) {

        // 删除
        Mapper.deleteById(id);
    }


    /**
     * @param id
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public CommonPhoneDO get(Long id) {
        return Mapper.selectById(id);
    }

    /**
     * @param pageReqVO
     * @return
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @Override
    public PageResult<CommonPhoneRespVO> getPage(CommonPhonePageReqVO pageReqVO) {
        if (StrUtil.isEmpty(pageReqVO.getVillageIds())) {
            List<Long> villageIdList = DataIsolationUtils.getVillageIds();
            StringBuilder sb1 = new StringBuilder();
            sb1.append("(");
            villageIdList.forEach(villageId -> {
                sb1.append("REGEXP_LIKE(village_ids, '(^|,)" + villageId + "($|,)') OR ");
            });
            sb1.append(")");

            String string = sb1.toString();
            string = string.substring(0, string.length() - 4);
            pageReqVO.setVillageIds(string + ")");
        } else {
            pageReqVO.setVillageIds("REGEXP_LIKE(village_ids, '(^|,)" + pageReqVO.getVillageIds() + "($|,)')");
        }
        PageResult<CommonPhoneDO> commonPhoneDOPageResult = Mapper.selectPage(pageReqVO);
        PageResult<CommonPhoneRespVO> pageResult = BeanUtils.toBean(commonPhoneDOPageResult, CommonPhoneRespVO.class);

//            List<CommonPhoneRespVO> list = pageResult.getList();
//            if (CollectionUtils.isNotEmpty(list)) {
//                list.forEach(commonPhoneRespVO -> {
//                    List<String> villageIdList = List.of(commonPhoneRespVO.getVillageIds().split(","));
//                    StringBuilder sb = new StringBuilder();
//                    for (String villageId : villageIdList) {
//                        VillageDO villageDO = villageMapper.selectById(villageId);
//                        if (villageDO != null) {
//                            sb.append(villageDO.getName()).append(",");
//                        }
//                    }
//                    String villageNames = sb.toString();
//                    if (StrUtil.isNotEmpty(villageNames)) {
//                        villageNames = villageNames.substring(0, villageNames.length() - 1);
//                        commonPhoneRespVO.setVillageNames(villageNames);
//                    }
//                });
//
//            }
        return pageResult;
    }

}
