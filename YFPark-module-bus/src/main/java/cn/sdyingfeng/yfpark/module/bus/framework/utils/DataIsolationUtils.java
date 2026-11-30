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

import cn.sdyingfeng.yfpark.framework.common.exception.ServiceException;
import cn.sdyingfeng.yfpark.framework.common.util.spring.SpringUtils;
import com.alibaba.fastjson.JSONArray;
import com.alibaba.fastjson.JSONObject;
import cn.hutool.core.collection.CollUtil;

import java.util.ArrayList;
import java.util.List;

/**
 * @date 2025-02-28 17:52
 * @desc 数据隔离工具
 * <p>
 * 数据来源（DeptIdListProvider）：
 * 仅保留「请求头 deptIdList」链路（OpenPark 未迁移 Redis 缓存与 user_spercial_setting 查询）
 */
public class DataIsolationUtils {

    /**
     * 获取当前用户选择的园区 id 集合
     */
    public static List<Long> getVillageIds() {
        List<Long> idList = new ArrayList<>();
        JSONArray jsonArray = SpringUtils.getBean(DeptIdListProvider.class).getSelectedArray();
        if (CollUtil.isNotEmpty(jsonArray)) {
            for (int i = 0; i < jsonArray.size(); i++) {
                JSONObject obj = jsonArray.getJSONObject(i);
                long id = obj.getLongValue("id");
                idList.add(id);
            }
            return idList;
        }
        throw new ServiceException(501, "请选择所属园区");
    }

    /**
     * 获取当前用户选择的楼宇 id 集合
     */
    public static List<Long> getBuildIds() {
        List<Long> buildList = new ArrayList<>();
        JSONArray jsonArray = SpringUtils.getBean(DeptIdListProvider.class).getSelectedArray();
        if (CollUtil.isNotEmpty(jsonArray)) {
            for (int i = 0; i < jsonArray.size(); i++) {
                JSONObject obj = jsonArray.getJSONObject(i);

                JSONArray buildArray = obj.getJSONArray("build");
                List<Long> build = new ArrayList<>();
                for (int j = 0; j < buildArray.size(); j++) {
                    build.add(buildArray.getLong(j));
                }
                buildList.addAll(build);
            }
            return buildList;
        }
        throw new ServiceException(501, "请选择所属楼宇");
    }
}
