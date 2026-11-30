import request from '@/config/axios'

// 常用电话管理 VO
export interface VO {
  id: number // 编号
  type: string // 常用手机号类型
  name: string // 联系人
  phone: string // 号码
  status: string // 状态（1正常，0隐藏）
  villageIds: string // 园区id
}

// 常用电话管理 API
export const commonPhoneApi = {
  // 查询常用电话管理分页
  getPage: async (params: any) => {
    return await request.get({ url: `/bus/commonPhone/page`, params })
  },

  // 查询常用电话管理详情
  get: async (id: number) => {
    return await request.get({ url: `/bus/commonPhone/get?id=` + id })
  },

  // 新增常用电话管理
  create: async (data: VO) => {
    return await request.post({ url: `/bus/commonPhone/create`, data })
  },

  // 修改常用电话管理
  update: async (data: VO) => {
    return await request.put({ url: `/bus/commonPhone/update`, data })
  },

  // 删除常用电话管理
  delete: async (id: number) => {
    return await request.delete({ url: `/bus/commonPhone/delete?id=` + id })
  },

  // 导出常用电话管理 Excel
  export: async (params) => {
    return await request.download({ url: `/bus/commonPhone/export-excel`, params })
  }
}
