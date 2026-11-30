import request from '@/config/axios'

// 账单类型 VO
export interface BillCategoryVO {
  id: number
  orgId?: number
  parentId: number
  code: string
  name: string
  remark?: string
  sort: number
  status: number
  createTime?: Date
  children?: BillCategoryVO[]
}

// 查询账单类型列表（平铺数据，树构建由前端 handleTree 完成）
export const getBillCategoryList = (params: any) => {
  return request.get({ url: '/bus/bill-category/list', params })
}

// 查询账单类型详情
export const getBillCategory = (id: number) => {
  return request.get({ url: '/bus/bill-category/get?id=' + id })
}

// 新增账单类型
export const createBillCategory = (data: BillCategoryVO) => {
  return request.post({ url: '/bus/bill-category/create', data })
}

// 修改账单类型
export const updateBillCategory = (data: BillCategoryVO) => {
  return request.put({ url: '/bus/bill-category/update', data })
}

// 删除账单类型
export const deleteBillCategory = (id: number) => {
  return request.delete({ url: '/bus/bill-category/delete?id=' + id })
}
