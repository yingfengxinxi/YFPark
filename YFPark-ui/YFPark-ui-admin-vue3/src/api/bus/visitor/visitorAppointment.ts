/*
 * This file is part of YFPark SmartPark.
 *
 * @description  萤丰智慧园区 - 访客预约记录 API
 * @link  https://sdyingfeng.com
 * @contact  https://sdyingfeng.com 7*12 9:00-21:00
 */
import request from '@/config/axios'

export interface VisitorAppointmentVO {
  id?: number
  name?: string
  mobile?: string
  cardId?: string
  company?: string
  reason?: string
  villageIds?: string
  buildIds?: string
  roomIds?: string
  buildInfo?: string
  startTime?: string
  endTime?: string
  numberplate?: string
  status?: number
  remark?: string
  source?: number
  householdName?: string
  householdMobile?: string
  createTime?: string
}

// 访客预约记录 API
export const VisitorAppointmentApi = {
  // 查询访客预约记录分页
  getVisitorAppointmentPage: async (params: any) => {
    return await request.get({ url: `/bus/visitor-appointment/page`, params })
  },

  // 查询访客预约记录详情
  getVisitorAppointment: async (id: number) => {
    return await request.get({ url: `/bus/visitor-appointment/get?id=` + id })
  },

  // 新增访客预约记录
  createVisitorAppointment: async (data: VisitorAppointmentVO) => {
    return await request.post({ url: `/bus/visitor-appointment/create`, data })
  },

  // 修改访客预约记录
  updateVisitorAppointment: async (data: VisitorAppointmentVO) => {
    return await request.put({ url: `/bus/visitor-appointment/update`, data })
  },

  // 删除访客预约记录
  deleteVisitorAppointment: async (id: number) => {
    return await request.delete({ url: `/bus/visitor-appointment/delete?id=` + id })
  }
}
