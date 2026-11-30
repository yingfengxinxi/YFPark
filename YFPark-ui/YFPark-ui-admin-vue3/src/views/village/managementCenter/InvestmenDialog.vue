<!--
 * This file is part of YFPark SmartPark.  
 *   
 * @description  萤丰智慧园区
 * @link  https://sdyingfeng.com
 * @contact  https://sdyingfeng.com 7*12 9:00-21:00
-->
<template>
  <el-dialog v-model="investmenShow" title="选择部门/岗位" align-center>
    <!-- <el-alert
      title="由于人员会频繁因为离职、请假、调离等原因变动，所以系统不采取选择人员的方式，而是采取了部门+岗位双配置的方式。未来只要新员工归属到此部门中的此岗位，则会自动被选择，无需手动选择人员。"
      type="info"
      closable
      class="custom-alert"
    /> -->
    <el-row :gutter="20" class="m-t-20px">
      <el-col :span="24">
        <el-card
          class="!border-rd-4px w-100% box-border font-size-14px"
          style="border: 1px solid #f0f0f0 !important"
          shadow="never"
        >
          <template #header>
            <span class="font-size-14px"> 选择部门 </span>
          </template>
          <el-scrollbar height="200px">
            <el-tree
              v-loading="treeLoading"
              :data="departmentOptions"
              :props="defaultProps"
              :expand-on-click-node="false"
              :default-expanded-keys="['0']"
              node-key="id"
              :highlight-current="true"
              ref="treeRef"
              :current-node-key="defaultSelectedNodeId"
              @node-click="handleNodeClickDepartment"
            />
          </el-scrollbar>
        </el-card>
      </el-col>
      <!-- <el-col :span="12">
        <el-card
          class="!border-rd-4px w-100% box-border font-size-14px"
          style="border: 1px solid #f0f0f0 !important"
          shadow="never"
        >
          <template #header>
            <span class="font-size-14px"> 选择岗位 </span>
          </template>
          <el-scrollbar height="240px">
            <el-tree
              :data="stationOptions"
              :props="{ label: 'name', children: 'children' }"
              node-key="id"
              default-expand-all
              check-on-click-node
              :expand-on-click-node="false"
              @node-click="handleNodeClickStation"
            />
          </el-scrollbar>
        </el-card>
      </el-col> -->
      <el-col :span="24">
        <el-card
          class="!border-rd-4px w-100% box-border font-size-14px m-t-20px"
          style="border: 1px solid #f0f0f0 !important"
          shadow="never"
        >
          <template #header>
            <span class="font-size-14px">
              人员预览<el-tooltip
                content="列表展示的是此时的人员情况。后续会随着部门/岗位下人员的变化（新增、调离、离职等），调用的人员数据会自动变化。"
                placement="top"
              >
                <Icon class="m-l-5px" icon="fa:question-circle-o" />
              </el-tooltip>
            </span>
          </template>
          <el-scrollbar height="220px">
            <el-row v-loading="loading" :gutter="20" class="w-[calc(100%-10px)]">
              <el-col
                :span="3"
                class="!flex flex-col flex-items-center m-b-20px"
                v-for="(item, index) in list"
                :key="index"
              >
                <el-avatar
                  v-if="item.avatar !== ''"
                  size="large"
                  class="!bg-#1890ff m-0-auto"
                  style="width: 50px; height: 50px; line-height: 50px; font-size: 18px"
                  :src="item.avatar"
                />

                <el-avatar
                  v-else
                  size="large"
                  class="!bg-#1890ff m-0-auto"
                  style="width: 50px; height: 50px; line-height: 50px; font-size: 18px"
                >
                  {{ item.nickname.charAt(0) }}
                </el-avatar>
                <!-- <el-avatar
                size="large"
                class="!bg-#1890ff m-0-auto"
                style="width: 32px; height: 32px; line-height: 40px; font-size: 14px"
              >
                于
              </el-avatar> -->
                <div class="text-center mt-10px">{{ item.nickname }}</div>
              </el-col>
              <div class="text-center w-100% lh-200px" v-if="list.length === 0"> 暂无人员预览 </div>
            </el-row>
          </el-scrollbar>
        </el-card>
      </el-col>
    </el-row>
    <template #footer>
      <div class="dialog-footer">
        <el-button @click="investmenShow = false">取消</el-button>
        <el-button type="primary" @click="submitContract()"> 确定 </el-button>
      </div>
    </template>
  </el-dialog>
</template>
<script setup lang="ts">
const investmenShow = ref(false)
defineOptions({ name: 'InvestmenDialog' })
import { patrolPlanEquipmentApi } from '@/api/bus/patrol/planEquipment'
import { defaultProps, handleTree } from '@/utils/tree'
import * as UserApi from '@/api/system/user'
const defaultSelectedNodeId = ref(0) as any
const defaultSelectedNodeName = ref('') as any
/** 打开抽屉 */
const open = async (id?: number, name?: string) => {
  defaultSelectedNodeId.value = undefined
  defaultSelectedNodeName.value = ''
  if (id) {
    defaultSelectedNodeId.value = id
    defaultSelectedNodeName.value = name
    getList(id)
  }
  investmenShow.value = true
  GetdepartmentOptions()
  // GetstationOptions()
}
const emits = defineEmits(['success'])
const submitContract = () => {
  investmenShow.value = false
  emits('success', { id: defaultSelectedNodeId.value, name: defaultSelectedNodeName.value })
}
///岗位下拉数据
// const stationOptions = ref([])
// const GetstationOptions = async () => {
//   const data = await patrolPlanEquipmentApi.getStationList()
//   stationOptions.value = data
//   console.log(stationOptions.value)
// }
///部门下拉数据
const treeLoading = ref(false)
const departmentOptions = ref<any[]>([])
const GetdepartmentOptions = async () => {
  try {
    treeLoading.value = true
    const data = await patrolPlanEquipmentApi.getDeptList({})
    departmentOptions.value.push(...handleTree(data))
  } catch (error) {
  } finally {
    treeLoading.value = false
  }
}
const loading = ref(false)
const list = ref<any[]>([])
/** 查询列表 */
const getList = async (id) => {
  loading.value = true
  try {
    const data = await UserApi.getUserPage({ pageNo: -1, pageSize: -1, deptId: id } as any)
    list.value = data.list
  } finally {
    loading.value = false
  }
}
/**选择部门触发事件 */
const handleNodeClickDepartment = (data: any) => {
  console.log(data)
  defaultSelectedNodeId.value = data.id
  defaultSelectedNodeName.value = data.name
  getList(data.id)
}
defineExpose({ open }) // 提供 open 方法，用于打开弹窗
</script>
<style lang="scss" scoped>
.custom-alert {
  background-color: #f0f9ff;
  border: 1px solid #a3d6ff;
  color: #000000d9; /* 如果需要也可以改变文字颜色 */
  padding-right: 30px;
}
/* 修改选中背景颜色 */
::v-deep .el-tree--highlight-current .el-tree-node.is-current > .el-tree-node__content {
  background-color: #1890ff; /* 自定义选中背景颜色 */
  color: #ffffff; /* 自定义选中字体颜色 */
  font-weight: bold; /* 可选：字体加粗 */
  .el-tree-node__expand-icon {
    color: #fff;
  }
}
</style>
