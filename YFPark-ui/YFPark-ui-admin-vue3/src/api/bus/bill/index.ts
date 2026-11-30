import request from '@/config/axios'

// 账单 VO
export interface BillVO {
  id?: number
  orgId?: number
  villageId?: number
  villageName?: string
  contractId?: number
  roomId?: number
  roomName?: string
  customerId?: number
  customerName?: string
  feeCategoryId?: number
  feeCategoryName?: string
  billStartDate?: string
  billEndDate?: string
  payDate?: string
  taxRule?: number
  taxRate?: number
  amountWithTax?: number
  amountWithoutTax?: number
  taxAmount?: number
  actualAmount?: number
  actualPayDate?: string
  status?: number
  remark?: string
  createTime?: Date
}

// 查询账单分页
export const getBillPage = (params: any) => {
  return request.get({ url: '/bus/bill/page', params })
}

// 查询账单详情
export const getBill = (id: number) => {
  return request.get({ url: '/bus/bill/get?id=' + id })
}

// 新增账单
export const createBill = (data: BillVO) => {
  return request.post({ url: '/bus/bill/create', data })
}

// 修改账单
export const updateBill = (data: BillVO) => {
  return request.put({ url: '/bus/bill/update', data })
}

// 删除账单
export const deleteBill = (id: number) => {
  return request.delete({ url: '/bus/bill/delete?id=' + id })
}

// 确认收款（仅未支付账单可操作，需填写实际收款金额和日期）
export const confirmPayment = (data: {
  id: number
  actualAmount: number
  actualPayDate: string
}) => {
  return request.put({ url: '/bus/bill/confirm-payment', data })
}

// 作废账单（仅未支付账单可操作）
export const voidBill = (id: number) => {
  return request.put({ url: '/bus/bill/void?id=' + id })
}
