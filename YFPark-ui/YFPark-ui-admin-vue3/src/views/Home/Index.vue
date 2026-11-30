<template>
  <div class="home-page">
    <el-card shadow="never">
      <el-skeleton :loading="loading" animated>
        <div class="welcome-bar">
          <div class="flex items-center">
            <el-avatar :size="56" shape="square" class="mr-16px">
              <img src="@/assets/imgs/logoColor.png" alt="" />
            </el-avatar>
            <div>
              <div class="welcome-bar__title">
                {{ t('workplace.welcome') }} {{ username }} {{ t('workplace.happyDay') }}
              </div>
              <div class="welcome-bar__desc">{{ t('workplace.toady') }}，20℃ - 32℃！</div>
            </div>
          </div>
          <div class="welcome-bar__stats">
            <div class="stat-item">
              <div class="stat-item__label">产品</div>
              <CountTo
                class="stat-item__value"
                :start-val="0"
                :end-val="totalSate.project"
                :duration="2600"
              />
            </div>
            <div class="stat-item">
              <div class="stat-item__label">{{ t('workplace.toDo') }}</div>
              <CountTo
                class="stat-item__value"
                :start-val="0"
                :end-val="totalSate.todo"
                :duration="2600"
              />
            </div>
            <div class="stat-item">
              <div class="stat-item__label">{{ t('workplace.access') }}</div>
              <CountTo
                class="stat-item__value"
                :start-val="0"
                :end-val="totalSate.access"
                :duration="2600"
              />
            </div>
          </div>
        </div>
      </el-skeleton>
    </el-card>
  </div>

  <el-row class="mt-16px" :gutter="16" justify="space-between">
    <el-col :xl="16" :lg="16" :md="24" :sm="24" :xs="24" class="mb-16px">
      <el-card shadow="never">
        <template #header>
          <div class="card-header">
            <span class="card-header__title">产品</span>
          </div>
        </template>
        <el-skeleton :loading="loading" animated>
          <el-row :gutter="12" class="gap-y-12px">
            <el-col
              v-for="(item, index) in projects"
              :key="`card-${index}`"
              :xl="8"
              :lg="8"
              :md="8"
              :sm="24"
              :xs="24"
              class="!flex"
            >
              <el-card
                class="project-card flex-1 cursor-pointer"
                body-class="flex h-full flex-col"
                @click="handleProjectClick(item.url)"
              >
                <div class="flex items-center">
                  <Icon
                    :icon="item.icon"
                    :size="22"
                    class="mr-8px flex-none"
                    :style="{ color: item.color }"
                  />
                  <span class="project-card__name min-w-0 line-clamp-2" :title="item.name">{{
                    item.name
                  }}</span>
                </div>
                <div
                  class="project-card__desc mt-10px break-all line-clamp-2"
                  :title="item.desc"
                >
                  {{ item.desc }}
                </div>
              </el-card>
            </el-col>
          </el-row>
        </el-skeleton>
      </el-card>

      <el-row :gutter="16" class="mt-16px">
        <el-col :xl="10" :lg="10" :md="24" :sm="24" :xs="24">
          <el-card shadow="never" class="chart-card">
            <el-skeleton :loading="loading" animated>
              <Echart :options="pieOptionsData" :height="280" />
            </el-skeleton>
          </el-card>
        </el-col>
        <el-col :xl="14" :lg="14" :md="24" :sm="24" :xs="24">
          <el-card shadow="never" class="chart-card">
            <el-skeleton :loading="loading" animated>
              <Echart :options="barOptionsData" :height="280" />
            </el-skeleton>
          </el-card>
        </el-col>
      </el-row>
    </el-col>
    <el-col :xl="8" :lg="8" :md="24" :sm="24" :xs="24" class="mb-16px">
      <el-card shadow="never">
        <template #header>
          <div class="card-header">
            <span class="card-header__title">{{ t('workplace.shortcutOperation') }}</span>
          </div>
        </template>
        <el-skeleton :loading="loading" animated>
          <el-row>
            <el-col v-for="item in shortcut" :key="`team-${item.name}`" :span="8" class="mb-12px">
              <div class="shortcut-item">
                <Icon :icon="item.icon" class="mr-8px" :style="{ color: item.color }" />
                <el-link type="default" :underline="false" @click="handleShortcutClick(item.url)">
                  {{ item.name }}
                </el-link>
              </div>
            </el-col>
          </el-row>
        </el-skeleton>
      </el-card>
      <el-card shadow="never" class="mt-16px">
        <template #header>
          <div class="card-header">
            <span class="card-header__title">{{ t('workplace.notice') }}</span>
            <el-link type="primary" :underline="false">{{ t('action.more') }}</el-link>
          </div>
        </template>
        <el-skeleton :loading="loading" animated>
          <div
            v-for="(item, index) in notice"
            :key="`dynamics-${index}`"
            class="notice-item"
          >
            <el-avatar :size="32" shape="square" class="mr-12px flex-none">
              <img src="@/assets/imgs/logoColor.png" alt="" />
            </el-avatar>
            <div class="min-w-0 flex-1">
              <div class="notice-item__title">
                <Highlight :keys="item.keys.map((v) => t(v))">
                  {{ item.type }} : {{ item.title }}
                </Highlight>
              </div>
              <div class="notice-item__date">
                {{ formatTime(item.date, 'yyyy-MM-dd') }}
              </div>
            </div>
          </div>
        </el-skeleton>
      </el-card>
    </el-col>
  </el-row>
</template>
<script lang="ts" setup>
import { set } from 'lodash-es'
import { EChartsOption } from 'echarts'
import { formatTime } from '@/utils'

import { useUserStore } from '@/store/modules/user'
// import { useWatermark } from '@/hooks/web/useWatermark'
import type { WorkplaceTotal, Project, Notice, Shortcut } from './types'
import { pieOptions, barOptions } from './echarts-data'
import { useRouter } from 'vue-router'

defineOptions({ name: 'Index' })

const { t } = useI18n()
const router = useRouter()
const userStore = useUserStore()
// const { setWatermark } = useWatermark()
const loading = ref(true)
const username = userStore.getUser.nickname
const pieOptionsData = reactive<EChartsOption>(pieOptions) as EChartsOption
// 获取统计数
let totalSate = reactive<WorkplaceTotal>({
  project: 0,
  access: 0,
  todo: 0
})

const getCount = async () => {
  const data = {
    project: 40,
    access: 2340,
    todo: 10
  }
  totalSate = Object.assign(totalSate, data)
}

// 获取项目数
let projects = reactive<Project[]>([])
const getProject = async () => {
  const data = [
    {
      name: '智慧园区',
      desc: '引领园区数字化、智慧化潮流',
      icon: 'ep:office-building',
      color: '#3b82f6',
      url: 'https://sdyingfeng.com/'
    },
    {
      name: '智慧工地',
      desc: '赋能工地数字化转型，打造三级智慧工地',
      icon: 'ep:tools',
      color: '#3b82f6',
      url: 'https://sdyingfeng.com/?gongdi'
    },
    {
      name: '智慧社区',
      desc: '“政府主导型”智慧社区，打造以人为本的智慧社区',
      icon: 'ep:house',
      color: '#3b82f6',
      url: 'https://sdyingfeng.com/?shequ'
    },
    {
      name: '数字乡村',
      desc: '乡村振兴服务平台',
      icon: 'ep:place',
      color: '#3b82f6',
      url: 'https://sdyingfeng.com/?szxc'
    },
    {
      name: '智慧出行',
      desc: '企业级运营的打车软件',
      icon: 'ep:van',
      color: '#3b82f6',
      url: 'https://sdyingfeng.com/?chuxing'
    },
    {
      name: '网格化管理服务平台',
      desc: '智慧街道、智慧网格化',
      icon: 'ep:grid',
      color: '#3b82f6',
      url: 'https://sdyingfeng.com/?wanggehua'
    }
  ]
  projects = Object.assign(projects, data)
}

// 获取通知公告
let notice = reactive<Notice[]>([])
const getNotice = async () => {
  const data = [
    {
      title: '系统支持 JDK 8/17/21，Vue 2/3',
      type: '技术兼容性',
      keys: ['JDK', 'Vue'],
      date: new Date()
    },
    {
      title: '后端提供 Spring Boot 2.7/3.2 + Cloud 双架构',
      type: '架构灵活性',
      keys: ['Boot', 'Cloud'],
      date: new Date()
    },
    {
      title: '全部开源，个人与企业可 100% 直接使用，无需授权',
      type: '开源免授权',
      keys: ['无需授权'],
      date: new Date()
    },
    {
      title: '国内使用最广泛的快速开发平台，远超 10w+ 企业使用',
      type: '广泛企业认可',
      keys: ['最广泛', '10w+'],
      date: new Date()
    }
  ]
  notice = Object.assign(notice, data)
}

// 获取快捷入口
let shortcut = reactive<Shortcut[]>([])

const getShortcut = async () => {
  const data = [
    {
      name: '首页',
      icon: 'ion:home-outline',
      url: '/',
      color: '#1fdaca'
    },
    {
      name: '商城中心',
      icon: 'ep:shop',
      url: '/mall/home',
      color: '#ff6b6b'
    },
    {
      name: 'CRM 系统',
      icon: 'simple-icons:civicrm',
      url: '/crm/backlog',
      color: '#4daf1bc9'
    },
    {
      name: 'IoT 物联网',
      icon: 'fa-solid:hdd',
      url: '/iot/home',
      color: '#1a73e8'
    }
  ]
  shortcut = Object.assign(shortcut, data)
}

// 用户来源
const getUserAccessSource = async () => {
  const data = [
    { value: 335, name: 'analysis.directAccess' },
    { value: 310, name: 'analysis.mailMarketing' },
    { value: 234, name: 'analysis.allianceAdvertising' },
    { value: 135, name: 'analysis.videoAdvertising' },
    { value: 1548, name: 'analysis.searchEngines' }
  ]
  set(
    pieOptionsData,
    'legend.data',
    data.map((v) => t(v.name))
  )
  pieOptionsData!.series![0].data = data.map((v) => {
    return {
      name: t(v.name),
      value: v.value
    }
  })
}
const barOptionsData = reactive<EChartsOption>(barOptions) as EChartsOption

// 周活跃量
const getWeeklyUserActivity = async () => {
  const data = [
    { value: 13253, name: 'analysis.monday' },
    { value: 34235, name: 'analysis.tuesday' },
    { value: 26321, name: 'analysis.wednesday' },
    { value: 12340, name: 'analysis.thursday' },
    { value: 24643, name: 'analysis.friday' },
    { value: 1322, name: 'analysis.saturday' },
    { value: 1324, name: 'analysis.sunday' }
  ]
  set(
    barOptionsData,
    'xAxis.data',
    data.map((v) => t(v.name))
  )
  set(barOptionsData, 'series', [
    {
      name: t('analysis.activeQuantity'),
      data: data.map((v) => v.value),
      type: 'bar'
    }
  ])
}

const getAllApi = async () => {
  await Promise.all([
    getCount(),
    getProject(),
    getNotice(),
    getShortcut(),
    getUserAccessSource(),
    getWeeklyUserActivity()
  ])
  loading.value = false
}

const handleProjectClick = (url: string) => {
  window.open(url, '_blank')
}

const handleShortcutClick = (url: string) => {
  router.push(url)
}

getAllApi()
</script>

<style lang="scss" scoped>
:deep(.el-card) {
  border: 1px solid #ebeef5;
  border-radius: 10px;
  box-shadow: 0 1px 2px rgb(0 0 0 / 4%);
}

:deep(.el-card__header) {
  padding: 18px 20px 0;
  border-bottom: none;
}

:deep(.el-card__body) {
  padding: 16px 20px 20px;
}

.welcome-bar {
  display: flex;
  flex-wrap: wrap;
  gap: 16px;
  align-items: center;
  justify-content: space-between;

  &__title {
    font-size: 18px;
    font-weight: 600;
    line-height: 26px;
    color: #1f2329;
  }

  &__desc {
    margin-top: 8px;
    font-size: 13px;
    color: #909399;
  }

  &__stats {
    display: flex;
    align-items: center;
  }
}

.stat-item {
  min-width: 100px;
  padding: 0 24px;
  text-align: right;
  border-left: 1px solid #ebeef5;

  &:first-child {
    padding-left: 0;
    border-left: none;
  }

  &:last-child {
    padding-right: 0;
  }

  &__label {
    margin-bottom: 8px;
    font-size: 12px;
    color: #909399;
  }

  &__value {
    font-size: 22px;
    font-weight: 600;
    color: #1f2329;
  }
}

.card-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  line-height: 22px;

  &__title {
    font-size: 15px;
    font-weight: 600;
    color: #1f2329;
  }

  :deep(.el-link) {
    font-size: 13px;
  }
}

.project-card {
  transition:
    border-color 0.2s,
    box-shadow 0.2s;

  :deep(.el-card__body) {
    padding: 16px;
  }

  &:hover {
    border-color: var(--el-color-primary-light-5);
    box-shadow: 0 4px 12px rgb(0 0 0 / 6%);
  }

  &__name {
    font-size: 14px;
    font-weight: 600;
    line-height: 20px;
    color: #1f2329;
  }

  &__desc {
    font-size: 12px;
    line-height: 18px;
    color: #909399;
  }
}

.chart-card {
  height: 100%;

  :deep(.el-card__body) {
    padding: 12px;
  }
}

.shortcut-item {
  display: flex;
  align-items: center;
  font-size: 13px;

  :deep(.el-link) {
    font-size: 13px;
    color: #303133;
  }
}

.notice-item {
  display: flex;
  align-items: flex-start;
  padding: 14px 0;

  &:first-child {
    padding-top: 0;
  }

  &:last-child {
    padding-bottom: 0;
  }

  & + & {
    border-top: 1px solid #f2f3f5;
  }

  &__title {
    font-size: 13px;
    line-height: 20px;
    color: #303133;
  }

  &__date {
    margin-top: 6px;
    font-size: 12px;
    color: #a8abb2;
  }
}
</style>
