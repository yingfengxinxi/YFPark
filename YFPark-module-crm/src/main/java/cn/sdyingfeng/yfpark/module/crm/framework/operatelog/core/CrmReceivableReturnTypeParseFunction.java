/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.crm.framework.operatelog.core;

import cn.hutool.core.util.StrUtil;
import cn.sdyingfeng.yfpark.framework.dict.core.DictFrameworkUtils;
import com.mzt.logapi.service.IParseFunction;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import static cn.sdyingfeng.yfpark.module.crm.enums.DictTypeConstants.CRM_RECEIVABLE_RETURN_TYPE;

/**
 * CRM 回款方式的 {@link IParseFunction} 实现类
 *
 * @author YFPark
 */
@Slf4j
@Component
public class CrmReceivableReturnTypeParseFunction implements IParseFunction {

    public static final String NAME = "getReceivableReturnType";

    @Override
    public boolean executeBefore() {
        return true; // 先转换值后对比
    }

    @Override
    public String functionName() {
        return NAME;
    }

    @Override
    public String apply(Object value) {
        if (StrUtil.isEmptyIfStr(value)) {
            return "";
        }
        return DictFrameworkUtils.parseDictDataLabel(CRM_RECEIVABLE_RETURN_TYPE, value.toString());
    }

}
