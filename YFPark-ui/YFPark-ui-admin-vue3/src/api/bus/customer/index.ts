/*
 * 萤丰智慧园区 - 客户管理 API
 */
import request from '@/config/axios'

export interface CustomerVO {
  id?: number
  villageId?: number
  villageName?: string
  name?: string
  shortName?: string
  creditCode?: string
  legalPerson?: string
  contactPerson?: string
  contactMobile?: string
  email?: string
  status?: number
  address?: string
  remark?: string
  createTime?: Date
}

export const CustomerApi = {
  // 查询客户分页
  getCustomerPage: async (params: any) => {
    return await request.get({ url: `/bus/customer/page`, params })
  },
  // 查询启用客户精简列表（下拉用）
  getCustomerSimpleList: async (villageId?: number) => {
    return await request.get({ url: `/bus/customer/simple-list`, params: { villageId } })
  },
  // 查询客户详情
  getCustomer: async (id: number) => {
    return await request.get({ url: `/bus/customer/get?id=` + id })
  },
  // 新增客户
  createCustomer: async (data: CustomerVO) => {
    return await request.post({ url: `/bus/customer/create`, data })
  },
  // 修改客户
  updateCustomer: async (data: CustomerVO) => {
    return await request.put({ url: `/bus/customer/update`, data })
  },
  // 删除客户
  deleteCustomer: async (id: number) => {
    return await request.delete({ url: `/bus/customer/delete?id=` + id })
  }
}
