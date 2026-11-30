/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.framework.utils;

import cn.hutool.core.util.StrUtil;
import cn.sdyingfeng.yfpark.framework.common.util.servlet.ServletUtils;
import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONArray;
import org.springframework.stereotype.Repository;

/**
 * 园区选择（deptIdList）数据提供者
 * <p>
 * 说明：OpenPark 未迁移 system 模块的 Redis 缓存与 user_spercial_setting 查询能力，
 * 这里仅保留「请求头 deptIdList」这一条获取链路，保持与旧前端兼容。
 * <p>
 * 约定：
 * 1. 请求头传 none 时，表示该请求豁免园区数据隔离
 * 2. 无请求上下文（定时任务、MQ 消费等）时返回 null，由调用方决定默认行为
 */
@Repository
public class DeptIdListProvider {

    /**
     * 前端豁免标记：请求头 deptIdList = none 时，跳过园区数据隔离
     */
    public static final String NONE_MARKER = "none";

    /**
     * 园区选择请求头名称
     */
    private static final String HEADER_NAME = "deptIdList";

    /**
     * 获取当前登录用户的园区选择原始内容（JSON 数组字符串）
     * <p>
     * 返回 null 的场景：无请求上下文、请求头为空、请求头为豁免标记 none
     */
    public String getRawContent() {
        // 1. 优先取请求头（兼容旧版前端）
        String header;
        try {
            header = ServletUtils.getRequest() == null ? null : ServletUtils.getRequest().getHeader(HEADER_NAME);
        } catch (Exception e) {
            return null;
        }
        if (StrUtil.isBlank(header)) {
            return null;
        }
        if (NONE_MARKER.equals(header.trim())) {
            // 豁免标记：跳过园区数据隔离
            return null;
        }
        return unwrapQuote(header);
    }

    /**
     * 获取当前登录用户的园区选择 JSON 数组
     * <p>
     * 未选择园区时返回 null，由调用方决定默认行为（抛异常、不隔离等）
     */
    public JSONArray getSelectedArray() {
        String raw = getRawContent();
        if (StrUtil.isEmpty(raw)) {
            return null;
        }
        return JSON.parseArray(raw);
    }

    /**
     * 剥离请求头内容外层的双引号
     */
    private String unwrapQuote(String header) {
        String trimmed = header.trim();
        if (trimmed.length() >= 2 && trimmed.startsWith("\"") && trimmed.endsWith("\"")) {
            return trimmed.substring(1, trimmed.length() - 1);
        }
        return trimmed;
    }

}
