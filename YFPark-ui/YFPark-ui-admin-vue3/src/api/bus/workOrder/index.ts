/*
 * 萤丰智慧园区 - 报事报修工单 API
 */
import request from '@/config/axios'

export interface WorkOrderVO {
  id?: number
  orderNo?: string
  title?: string
  type?: string
  priority?: string
  status?: number
  villageId?: number
  buildId?: number
  roomId?: number
  villageName?: string
  buildName?: string
  roomName?: string
  customerId?: number
  customerName?: string
  reporterName?: string
  reporterMobile?: string
  handlerId?: number
  handlerName?: string
  description?: string
  remark?: string
  submitTime?: number | string
  dispatchTime?: number | string
  acceptTime?: number | string
  startTime?: number | string
  finishTime?: number | string
  closeTime?: number | string
  cancelTime?: number | string
  rating?: number
  evaluateComment?: string
  evaluateTime?: number | string
  evaluatorId?: number
  createTime?: number | string
}

export interface WorkOrderLogVO {
  id?: number
  workOrderId?: number
  action?: number
  fromStatus?: number
  toStatus?: number
  operatorId?: number
  operatorName?: string
  remark?: string
  createTime?: number | string
}

// 报事报修工单 API
export const WorkOrderApi = {
  // 查询工单分页
  getWorkOrderPage: async (params: any) => {
    return await request.get({ url: `/bus/work-order/page`, params })
  },

  // 查询工单详情
  getWorkOrder: async (id: number) => {
    return await request.get({ url: `/bus/work-order/get?id=` + id })
  },

  // 新增工单
  createWorkOrder: async (data: WorkOrderVO) => {
    return await request.post({ url: `/bus/work-order/create`, data })
  },

  // 修改工单
  updateWorkOrder: async (data: WorkOrderVO) => {
    return await request.put({ url: `/bus/work-order/update`, data })
  },

  // 删除工单
  deleteWorkOrder: async (id: number) => {
    return await request.delete({ url: `/bus/work-order/delete?id=` + id })
  },

  // 派单
  dispatchWorkOrder: async (data: any) => {
    return await request.put({ url: `/bus/work-order/dispatch`, data })
  },

  // 接单
  acceptWorkOrder: async (data: any) => {
    return await request.put({ url: `/bus/work-order/accept`, data })
  },

  // 开始处理
  startWorkOrder: async (data: any) => {
    return await request.put({ url: `/bus/work-order/start`, data })
  },

  // 处理完成
  finishWorkOrder: async (data: any) => {
    return await request.put({ url: `/bus/work-order/finish`, data })
  },

  // 验收关闭
  closeWorkOrder: async (data: any) => {
    return await request.put({ url: `/bus/work-order/close`, data })
  },

  // 取消
  cancelWorkOrder: async (data: any) => {
    return await request.put({ url: `/bus/work-order/cancel`, data })
  },

  // 退回
  rejectWorkOrder: async (data: any) => {
    return await request.put({ url: `/bus/work-order/reject`, data })
  },

  // 评价
  evaluateWorkOrder: async (data: any) => {
    return await request.put({ url: `/bus/work-order/evaluate`, data })
  },

  // 查询流转日志
  getWorkOrderLogList: async (workOrderId: number) => {
    return await request.get({ url: `/bus/work-order/log-list?workOrderId=` + workOrderId })
  },

  // 导出工单 Excel
  exportWorkOrder: async (params) => {
    return await request.download({ url: `/bus/work-order/export-excel`, params })
  }
}
