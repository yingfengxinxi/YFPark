/*
 * This file is part of YFPark SmartPark.
 *
 * @description  萤丰智慧园区 - 项目房间 API
 * @link  https://sdyingfeng.com
 * @contact  https://sdyingfeng.com 7*12 9:00-21:00
 */
import request from '@/config/axios'

export interface RoomVO {
  id?: number
  roomNumber?: string
  roomName?: string
  roomAliasId?: string
  buildId?: number
  layerId?: number
  villageId?: number
  buildArea?: number
  insideArea?: number
  rentalArea?: number
  decoration?: string
  roomStatus?: number
  sort?: number
  status?: number
  buildName?: string
  layerName?: string
}

// 项目房间 API
export const RoomApi = {
  // 查询房间分页
  getRoomPage: async (params: any) => {
    return await request.get({ url: `/bus/room/page`, params })
  },

  // 查询房间详情
  getRoom: async (id: number) => {
    return await request.get({ url: `/bus/room/get?id=` + id })
  },

  // 新增房间
  createRoom: async (data: RoomVO) => {
    return await request.post({ url: `/bus/room/create`, data })
  },

  // 修改房间
  updateRoom: async (data: RoomVO) => {
    return await request.put({ url: `/bus/room/update`, data })
  },

  // 删除房间
  deleteRoom: async (id: number) => {
    return await request.delete({ url: `/bus/room/delete?id=` + id })
  }
}
