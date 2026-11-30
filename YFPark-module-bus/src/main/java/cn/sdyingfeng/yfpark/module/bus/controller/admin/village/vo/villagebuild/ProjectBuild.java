/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bus.controller.admin.village.vo.villagebuild;

import lombok.Data;

import java.util.List;

/**
 * @ClassName ProjectBuild
 * @Description TODO
 * @Author SUNk
 * @Date 2024/6/26 16:26
 * @ModifyDate 2024/6/26 16:26
 * @Version 1.0
 */
@Data
public class ProjectBuild {
    private Long id;
    private String type;
    private List<Long> build;
}
