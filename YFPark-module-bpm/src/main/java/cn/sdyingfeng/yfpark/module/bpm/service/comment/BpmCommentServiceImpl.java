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
import cn.sdyingfeng.yfpark.module.bpm.service.task.BpmTaskService;
import jakarta.annotation.Resource;
import jakarta.validation.Valid;
import org.flowable.engine.TaskService;
import org.flowable.engine.task.Comment;
import org.flowable.task.api.Task;
import org.springframework.context.annotation.Lazy;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 流程评论 Service 实现类
 *
 * @author YFPark
 */
@Service
public class BpmCommentServiceImpl implements BpmCommentService {

    @Resource
    private TaskService taskService;
    @Resource
    @Lazy // 延迟加载，避免循环依赖
    private BpmTaskService bpmTaskService;

    @Override
    public List<Comment> getCommentListByProcessInstanceId(String processInstanceId) {
        return taskService.getProcessInstanceComments(processInstanceId);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void createComment(@Valid BpmCommentCreateReqVO reqVO) {
        Task task = bpmTaskService.validateTaskExists(reqVO.getTaskId());
        createComment(task.getId(), task.getProcessInstanceId(), BpmCommentTypeEnum.COMMENT, reqVO.getMessage());
    }

    @Override
    public void createComment(String taskId, String processInstanceId, BpmCommentTypeEnum type, Object... params) {
        taskService.addComment(taskId, processInstanceId, type.getType(), type.formatComment(params));
    }

}
