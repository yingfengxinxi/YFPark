/*
 * This file is part of YFPark SmartPark.
 *
 * @description  萤丰智慧园区 - 项目楼层 API
 * @link  https://sdyingfeng.com
 * @contact  https://sdyingfeng.com 7*12 9:00-21:00
 */
import request from '@/config/axios'

// 楼层 API
export const FloorApi = {
  // 查询楼层分页
  getlayerPage: async (params: any) => {
    return await request.get({ url: `/bus/layer/page`, params })
  },

  // 查询楼层详情
  getlayer: async (id: number) => {
    return await request.get({ url: `/bus/layer/get?id=` + id })
  },

  // 创建楼层
  createlayer: async (data: any) => {
    return await request.post({ url: `/bus/layer/create`, data })
  },

  // 修改楼层
  updatelayer: async (data: any) => {
    return await request.put({ url: `/bus/layer/update`, data })
  },

  // 删除楼层
  deletelayer: async (id: number) => {
    return await request.delete({ url: `/bus/layer/delete?id=` + id })
  }
}
