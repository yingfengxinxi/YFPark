import request from '@/config/axios'

export interface ContractBillItem {
  feeCategoryId?: number
  billStartDate?: string
  billEndDate?: string
  payDate?: string
  taxRule?: number
  taxRate?: number
  amountWithTax?: number
  amountWithoutTax?: number
  taxAmount?: number
  remark?: string
  sort?: number
}

export interface ContractVO {
  id?: number
  contractNo?: string
  contractName?: string
  contractType?: string
  status?: string
  customerId?: number
  customerName?: string
  roomId?: number
  roomName?: string
  villageId?: number
  villageName?: string
  rentalArea?: number
  signer?: string
  signDate?: string
  startDate?: string
  endDate?: string
  handlerId?: number
  handlerName?: string
  remark?: string
  fileUrls?: string[]
  billItems?: ContractBillItem[]
  rejectReason?: string
  auditTime?: Date
  createTime?: Date
}

// 查询合同分页
export const getContractPage = async (params: any) => {
  return await request.get({ url: `/bus/contract/page`, params })
}

// 查询合同详情
export const getContract = async (id: number) => {
  return await request.get({ url: `/bus/contract/get?id=` + id })
}

// 新增合同
export const createContract = async (data: ContractVO) => {
  return await request.post({ url: `/bus/contract/create`, data })
}

// 修改合同
export const updateContract = async (data: ContractVO) => {
  return await request.put({ url: `/bus/contract/update`, data })
}

// 删除合同
export const deleteContract = async (id: number) => {
  return await request.delete({ url: `/bus/contract/delete?id=` + id })
}

// 提交审核
export const submitContractAudit = async (id: number) => {
  return await request.put({ url: `/bus/contract/submit-audit?id=` + id })
}

// 审核合同
export const auditContract = async (data: { id: number; approved: boolean; rejectReason?: string }) => {
  return await request.put({ url: `/bus/contract/audit`, data })
}

// 作废合同
export const voidContract = async (id: number) => {
  return await request.put({ url: `/bus/contract/void?id=` + id })
}

// 退租
export const terminateContract = async (id: number) => {
  return await request.put({ url: `/bus/contract/terminate?id=` + id })
}

// 标记到期
export const expireContract = async (id: number) => {
  return await request.put({ url: `/bus/contract/expire?id=` + id })
}

// 续签合同
export const renewContract = async (id: number) => {
  return await request.post({ url: `/bus/contract/renew?id=` + id })
}
