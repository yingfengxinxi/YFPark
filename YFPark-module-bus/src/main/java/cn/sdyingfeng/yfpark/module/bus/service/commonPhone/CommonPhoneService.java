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

import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.commonPhone.vo.CommonPhonePageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.commonPhone.vo.CommonPhoneRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.commonPhone.vo.CommonPhoneSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.commonPhone.CommonPhoneDO;
import jakarta.validation.Valid;

/**
 * 常用电话管理 Service 接口
 */
public interface CommonPhoneService {

    /**
     * 创建常用电话管理
     *
     * @param createReqVO 创建信息
     * @return 编号
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    Long create(@Valid CommonPhoneSaveReqVO createReqVO);

    /**
     * 更新常用电话管理
     *
     * @param updateReqVO 更新信息
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    void update(@Valid CommonPhoneSaveReqVO updateReqVO);

    /**
     * 删除常用电话管理
     *
     * @param id 编号
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    void delete(Long id);

    /**
     * 获得常用电话管理
     *
     * @param id 编号
     * @return 常用电话管理
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    CommonPhoneDO get(Long id);

    /**
     * 获得常用电话管理分页
     *
     * @param pageReqVO 分页查询
     * @return 常用电话管理分页
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    PageResult<CommonPhoneRespVO> getPage(CommonPhonePageReqVO pageReqVO);

}
