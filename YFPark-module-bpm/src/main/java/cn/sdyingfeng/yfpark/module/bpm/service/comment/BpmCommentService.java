/*
 * +----------------------------------------------------------------------
 * | 萤丰智慧园区 -- 赋能园区发展，助力企业数字化转型。
 * +----------------------------------------------------------------------
 * | Copyright (c) 2021-2026 山东萤丰信息技术有限公司 All rights reserved.
 * +----------------------------------------------------------------------
 * | Author: YFPark Team (https://sdyingfeng.com)
 * +----------------------------------------------------------------------
 */

package cn.sdyingfeng.yfpark.module.bpm.service.comment;

import cn.sdyingfeng.yfpark.module.bpm.controller.admin.comment.vo.BpmCommentCreateReqVO;
import cn.sdyingfeng.yfpark.module.bpm.enums.task.BpmCommentTypeEnum;
import jakarta.validation.Valid;
import org.flowable.engine.task.Comment;

import java.util.List;

/**
 * 流程评论 Service 接口
 *
 * @author YFPark
 */
public interface BpmCommentService {

    /**
     * 获得指定流程实例的评论列表
     *
     * @param processInstanceId 流程实例的编号
     * @return 评论列表
     */
    List<Comment> getCommentListByProcessInstanceId(String processInstanceId);

    /**
     * 创建流程评论
     *
     * @param reqVO 评论请求
     */
    void createComment(@Valid BpmCommentCreateReqVO reqVO);

    /**
     * 创建流程评论
     *
     * @param taskId            任务编号
     * @param processInstanceId 流程实例编号
     * @param type              评论类型
     * @param params            评论模板参数
     */
    void createComment(String taskId, String processInstanceId, BpmCommentTypeEnum type, Object... params);

}
