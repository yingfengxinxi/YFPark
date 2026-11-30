/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.commonPhone;

import cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageParam;
import cn.sdyingfeng.yfpark.framework.common.pojo.PageResult;
import cn.sdyingfeng.yfpark.framework.common.util.object.BeanUtils;
import cn.sdyingfeng.yfpark.framework.idempotent.core.annotation.Idempotent;
import cn.sdyingfeng.yfpark.framework.idempotent.core.keyresolver.impl.UserIdempotentKeyResolver;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.commonPhone.vo.CommonPhonePageReqVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.commonPhone.vo.CommonPhoneRespVO;
import cn.sdyingfeng.yfpark.module.bus.controller.admin.commonPhone.vo.CommonPhoneSaveReqVO;
import cn.sdyingfeng.yfpark.module.bus.dal.dataobject.commonPhone.CommonPhoneDO;
import cn.sdyingfeng.yfpark.module.bus.service.commonPhone.CommonPhoneService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.annotation.Resource;
import jakarta.validation.Valid;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import java.util.List;
import static cn.sdyingfeng.yfpark.framework.common.pojo.CommonResult.success;

@Tag(name = "管理后台 - 常用电话管理")
@RestController
@RequestMapping("/bus/commonPhone")
@Validated
public class CommonPhoneController {

    @Resource
    private CommonPhoneService Service;

    /**
     * 创建常用电话管理
     *
     * @param createReqVO {@code CommonPhoneSaveReqVO}
     * @return {@code CommonResult<Long>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PostMapping("/create")
    @Operation(summary = "创建常用电话管理")
    @Idempotent(timeout = 10, message = "正在处理中，请勿重复提交", keyResolver = UserIdempotentKeyResolver.class)
    public CommonResult<Long> create(@Valid @RequestBody CommonPhoneSaveReqVO createReqVO) {
        return success(Service.create(createReqVO));
    }

    /**
     * 更新常用电话管理
     *
     * @param updateReqVO {@code CommonPhoneSaveReqVO}
     * @return {@code CommonResult<Boolean>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @PutMapping("/update")
    @Operation(summary = "更新常用电话管理")
    @Idempotent(timeout = 10, message = "正在处理中，请勿重复提交", keyResolver = UserIdempotentKeyResolver.class)
    public CommonResult<Boolean> update(@Valid @RequestBody CommonPhoneSaveReqVO updateReqVO) {
        Service.update(updateReqVO);
        return success(true);
    }

    /**
     * 删除常用电话管理
     *
     * @param id {@code Long}
     * @return {@code CommonResult<Boolean>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @DeleteMapping("/delete")
    @Operation(summary = "删除常用电话管理")
    @Parameter(name = "id", description = "编号", required = true)
    public CommonResult<Boolean> delete(@RequestParam("id") Long id) {
        Service.delete(id);
        return success(true);
    }

    /**
     * 获得常用电话管理
     *
     * @param id {@code Long}
     * @return {@code CommonResult<CommonPhoneRespVO>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/get")
    @Operation(summary = "获得常用电话管理")
    @Parameter(name = "id", description = "编号", required = true, example = "1024")
    public CommonResult<CommonPhoneRespVO> get(@RequestParam("id") Long id) {
        CommonPhoneDO commonPhoneDO = Service.get(id);
        return success(BeanUtils.toBean(commonPhoneDO, CommonPhoneRespVO.class));
    }

    /**
     * 获得常用电话管理列表
     *
     * @param pageReqVO {@code CommonPhonePageReqVO}
     * @return {@code CommonResult<List<CommonPhoneRespVO>>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/getList")
    @Operation(summary = "获得常用电话管理列表")
    public CommonResult<List<CommonPhoneRespVO>> getList(@Valid CommonPhonePageReqVO pageReqVO) {
        pageReqVO.setPageSize(PageParam.PAGE_SIZE_NONE);
        return success(Service.getPage(pageReqVO).getList());
    }

    /**
     * 获得常用电话管理分页
     *
     * @param pageReqVO {@code CommonPhonePageReqVO}
     * @return {@code CommonResult<PageResult<CommonPhoneRespVO>>}
     * @author YFPark
     * 提示：此代码受法律保护，侵权必究。
     */
    @GetMapping("/page")
    @Operation(summary = "获得常用电话管理分页")
    public CommonResult<PageResult<CommonPhoneRespVO>> getPage(@Valid CommonPhonePageReqVO pageReqVO) {
        return success(Service.getPage(pageReqVO));
    }
}
