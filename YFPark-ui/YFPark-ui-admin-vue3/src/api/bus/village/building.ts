/*
 * This file is part of YFPark SmartPark.
 *
 * @description  萤丰智慧园区 - 楼宇API (历史兼容层)
 * @link  https://sdyingfeng.com
 * @contact  https://sdyingfeng.com 7*12 9:00-21:00
 *
 * 注意：此文件为历史兼容文件，包含 index.ts 核心 API + 历史方法
 * 新代码请直接使用 import { BuildApi } from './index'
 */

import request from '@/config/axios'
import { BuildApi } from './index'

export type BuildVO = import('./index').BuildVO
export type VillageBVO = import('./index').VillageBVO

const BuildingApi = {
  ...BuildApi,

  // ==================== 历史别名兼容 - URL 相同但方法名不同 ====================

  // 历史别名：getBuildingList → 标准名: getBuildList (约20处业务代码调用)
  getBuildingList: BuildApi.getBuildList,

  // 历史别名：projectBuild → 标准名: getBuildProjectBuild (1处 Architecture 调用)
  projectBuild: BuildApi.getBuildProjectBuild,

  // ==================== 历史遗留方法 - 仅旧代码使用 ====================

  // 根据项目ids查询相关楼宇列表 (账单模块使用)
  getBuildListByProjectIds: async (params: any) => {
    return await request.get({ url: `/bus/build/getBatchBuildList`, params })
  },


  // 剖面图查询 (房间状态管理使用)
  projectProfile: async (data: any) => {
    return await request.post({
      url: `/bus/build/projectProfileForV2`,
      data
    })
  },

  // 房态图房间标签 (房间状态管理使用，合同6标签 + 招/逾)
  roomTags: async (roomIds: number[]) => {
    return await request.post({
      url: `/bus/build/roomTags`,
      data: { roomIds }
    })
  },

  // 创建项目输入地址获取经纬度 (旧版地图组件使用)
  getLngLatByAddress: async (params: any) => {
    return await request.get({
      url: `/system/public/district/suggestion`,
      params
    })
  },

  // 根据经纬度逆向解析地址 (旧版地图组件使用)
  getAddressByLngLat: async (params: any) => {
    return await request.get({
      url: `/system/public/map/geocoder`,
      params
    })
  }
}

export { BuildApi, BuildingApi }
