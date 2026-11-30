<template>
  <ContentWrap>
    <!-- 搜索工作栏 -->
    <el-form class="-mb-[15px]" :model="queryParams" ref="queryFormRef" :inline="true" label-width="76px">
      <el-form-item label="工单编号" prop="orderNo">
        <el-input
          v-model="queryParams.orderNo"
          placeholder="请输入工单编号"
          clearable
          @keyup.enter="handleQuery"
          class="!w-[200px]"
        />
      </el-form-item>
      <el-form-item label="工单标题" prop="title">
        <el-input
          v-model="queryParams.title"
          placeholder="请输入工单标题"
          clearable
          @keyup.enter="handleQuery"
          class="!w-[200px]"
        />
      </el-form-item>
      <el-form-item label="工单类型" prop="type">
        <el-select v-model="queryParams.type" placeholder="请选择类型" clearable class="!w-[160px]">
          <el-option
            v-for="dict in getStrDictOptions(DICT_TYPE.BUS_WORK_ORDER_TYPE)"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="优先级" prop="priority">
        <el-select v-model="queryParams.priority" placeholder="请选择优先级" clearable class="!w-[140px]">
          <el-option
            v-for="dict in getStrDictOptions(DICT_TYPE.BUS_WORK_ORDER_PRIORITY)"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="所属项目" prop="villageId">
        <el-select v-model="queryParams.villageId" placeholder="请选择项目" clearable filterable class="!w-[180px]">
          <el-option v-for="item in villageList" :key="item.id" :label="item.name" :value="item.id" />
        </el-select>
      </el-form-item>
      <el-form-item label="报修人" prop="reporterName">
        <el-input
          v-model="queryParams.reporterName"
          placeholder="请输入报修人"
          clearable
          @keyup.enter="handleQuery"
          class="!w-[160px]"
        />
      </el-form-item>
      <el-form-item label="处理人" prop="handlerId">
        <el-select
          v-model="queryParams.handlerId"
          placeholder="请选择处理人"
          clearable
          filterable
          class="!w-[160px]"
        >
          <el-option v-for="user in userList" :key="user.id" :label="user.nickname" :value="user.id" />
        </el-select>
      </el-form-item>
      <el-form-item label="提交时间" prop="submitTime">
        <el-date-picker
          v-model="queryParams.submitTime"
          type="datetimerange"
          value-format="YYYY-MM-DD HH:mm:ss"
          start-placeholder="开始时间"
          end-placeholder="结束时间"
          class="!w-[360px]"
        />
      </el-form-item>
      <el-form-item>
        <el-button @click="handleQuery"><Icon icon="ep:search" class="mr-[5px]" /> 搜索</el-button>
        <el-button @click="resetQuery"><Icon icon="ep:refresh" class="mr-[5px]" /> 重置</el-button>
        <el-button type="primary" plain @click="openForm()">
          <Icon icon="ep:plus" class="mr-[5px]" /> 新增
        </el-button>
        <el-button type="success" plain :loading="exportLoading" @click="handleExport">
          <Icon icon="ep:download" class="mr-[5px]" /> 导出
        </el-button>
      </el-form-item>
    </el-form>
  </ContentWrap>

  <!-- 列表 -->
  <ContentWrap>
    <!-- 状态页签 -->
    <el-tabs v-model="activeStatus" @tab-change="handleStatusChange">
      <el-tab-pane label="全部" name="all" />
      <el-tab-pane
        v-for="dict in getIntDictOptions(DICT_TYPE.BUS_WORK_ORDER_STATUS)"
        :key="dict.value"
        :label="dict.label"
        :name="String(dict.value)"
      />
    </el-tabs>
    <el-table v-loading="loading" :data="list" :stripe="true" :show-overflow-tooltip="true">
      <el-table-column label="工单编号" align="center" prop="orderNo" min-width="150" />
      <el-table-column label="工单标题" align="left" prop="title" min-width="180" />
      <el-table-column label="类型" align="center" width="100">
        <template #default="scope">
          <dict-tag :type="DICT_TYPE.BUS_WORK_ORDER_TYPE" :value="scope.row.type" />
        </template>
      </el-table-column>
      <el-table-column label="优先级" align="center" width="90">
        <template #default="scope">
          <dict-tag :type="DICT_TYPE.BUS_WORK_ORDER_PRIORITY" :value="scope.row.priority" />
        </template>
      </el-table-column>
      <el-table-column label="状态" align="center" width="100">
        <template #default="scope">
          <dict-tag :type="DICT_TYPE.BUS_WORK_ORDER_STATUS" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="所属项目" align="center" prop="villageName" min-width="130" />
      <el-table-column label="所属企业" align="center" prop="customerName" min-width="150" />
      <el-table-column label="报修人" align="center" prop="reporterName" width="100" />
      <el-table-column label="联系电话" align="center" prop="reporterMobile" width="130" />
      <el-table-column label="处理人" align="center" prop="handlerName" width="100" />
      <el-table-column
        label="提交时间"
        align="center"
        prop="submitTime"
        :formatter="dateFormatter"
        width="180"
      />
      <el-table-column label="操作" fixed="right" width="300">
        <template #default="scope">
          <el-button link type="primary" @click="openDetail(scope.row)">详情</el-button>
          <!-- 已提交：编辑、派单 -->
          <el-button v-if="scope.row.status === 0" link type="primary" @click="openForm(scope.row.id)">
            编辑
          </el-button>
          <el-button v-if="scope.row.status === 0" link type="primary" @click="openDispatch(scope.row)">
            派单
          </el-button>
          <!-- 已派单：接单 -->
          <el-button v-if="scope.row.status === 1" link type="primary" @click="handleAction(scope.row, 'accept')">
            接单
          </el-button>
          <!-- 已接单：开始处理 -->
          <el-button v-if="scope.row.status === 2" link type="primary" @click="handleAction(scope.row, 'start')">
            开始处理
          </el-button>
          <!-- 处理中：处理完成 -->
          <el-button v-if="scope.row.status === 3" link type="primary" @click="handleAction(scope.row, 'finish')">
            处理完成
          </el-button>
          <!-- 处理完成：验收关闭 -->
          <el-button v-if="scope.row.status === 4" link type="primary" @click="handleAction(scope.row, 'close')">
            验收关闭
          </el-button>
          <!-- 已提交/已派单/已接单：取消 -->
          <el-button
            v-if="[0, 1, 2].includes(scope.row.status)"
            link
            type="warning"
            @click="handleAction(scope.row, 'cancel')"
          >
            取消
          </el-button>
          <!-- 已派单/已接单/处理中：退回 -->
          <el-button
            v-if="[1, 2, 3].includes(scope.row.status)"
            link
            type="warning"
            @click="handleAction(scope.row, 'reject')"
          >
            退回
          </el-button>
          <!-- 处理完成/验收关闭：评价查看 -->
          <el-button
            v-if="[4, 5].includes(scope.row.status) && !scope.row.rating"
            link
            type="success"
            @click="openEvaluate(scope.row)"
          >
            评价
          </el-button>
          <el-button
            v-if="[4, 5].includes(scope.row.status) && scope.row.rating"
            link
            type="primary"
            @click="openEvaluate(scope.row)"
          >
            查看评价
          </el-button>
          <el-button link type="danger" @click="handleDelete(scope.row.id)">删除</el-button>
        </template>
      </el-table-column>
    </el-table>
    <!-- 分页 -->
    <Pagination
      :total="total"
      v-model:page="queryParams.pageNo"
      v-model:limit="queryParams.pageSize"
      @pagination="getList"
    />
  </ContentWrap>

  <!-- 新增/编辑弹窗 -->
  <WorkOrderForm v-model="formVisible" :work-order-id="formId" @success="getList" />
  <!-- 派单弹窗 -->
  <DispatchDialog v-model="dispatchVisible" :work-order="currentRow" @success="getList" />
  <!-- 评价弹窗 -->
  <EvaluateDialog v-model="evaluateVisible" :work-order="currentRow" @success="getList" />
  <!-- 详情弹窗 -->
  <DetailDialog v-model="detailVisible" :work-order-id="currentRow.id" />
</template>

<script setup lang="ts">
import { WorkOrderApi, WorkOrderVO } from '@/api/bus/workOrder'
import { BuildApi } from '@/api/bus/village'
import { getSimpleUserList } from '@/api/system/user'
import { dateFormatter } from '@/utils/formatTime'
import download from '@/utils/download'
import { DICT_TYPE, getIntDictOptions, getStrDictOptions } from '@/utils/dict'
import WorkOrderForm from './WorkOrderForm.vue'
import DispatchDialog from './DispatchDialog.vue'
import EvaluateDialog from './EvaluateDialog.vue'
import DetailDialog from './DetailDialog.vue'

defineOptions({ name: 'WorkOrder' })

const message = useMessage() // 消息弹窗

const loading = ref(true)
const list = ref<WorkOrderVO[]>([])
const total = ref(0)
const villageList = ref<any[]>([])
const userList = ref<any[]>([]) // 处理人下拉
const activeStatus = ref('all') // 状态页签
const queryParams = reactive({
  pageNo: 1,
  pageSize: 10,
  orderNo: undefined,
  title: undefined,
  type: undefined,
  priority: undefined,
  villageId: undefined,
  reporterName: undefined,
  handlerId: undefined,
  status: undefined as number | undefined,
  submitTime: undefined as string[] | undefined
})
const queryFormRef = ref()

/** 查询列表 */
const getList = async () => {
  loading.value = true
  try {
    const data = await WorkOrderApi.getWorkOrderPage(queryParams)
    list.value = data.list
    total.value = data.total
  } finally {
    loading.value = false
  }
}

/** 搜索 */
const handleQuery = () => {
  queryParams.pageNo = 1
  getList()
}

/** 状态页签切换 */
const handleStatusChange = (name: any) => {
  queryParams.status = name === 'all' ? undefined : Number(name)
  handleQuery()
}

/** 重置 */
const resetQuery = () => {
  queryFormRef.value.resetFields()
  activeStatus.value = 'all'
  queryParams.status = undefined
  handleQuery()
}

/** 查询项目列表 */
const getVillageList = async () => {
  villageList.value = await BuildApi.getVillageList({})
}

/** 导出 */
const exportLoading = ref(false) // 导出的加载中
const handleExport = async () => {
  try {
    exportLoading.value = true
    const data = await WorkOrderApi.exportWorkOrder(queryParams)
    // 保存导出的 Excel 文件
    download.excel(data, '报事报修工单.xls')
  } catch {
  } finally {
    exportLoading.value = false
  }
}

// ========== 新增/编辑 ==========
const formVisible = ref(false)
const formId = ref<number>()
const openForm = (id?: number) => {
  formId.value = id
  formVisible.value = true
}

// ========== 派单/评价/详情 ==========
const dispatchVisible = ref(false)
const evaluateVisible = ref(false)
const detailVisible = ref(false)
const currentRow = ref<WorkOrderVO>({})

const openDispatch = (row: WorkOrderVO) => {
  currentRow.value = row
  dispatchVisible.value = true
}
const openEvaluate = (row: WorkOrderVO) => {
  currentRow.value = row
  evaluateVisible.value = true
}
const openDetail = (row: WorkOrderVO) => {
  currentRow.value = row
  detailVisible.value = true
}

/** 状态流转操作 */
const actionConfig: Record<string, { label: string; api: (data: any) => Promise<any> }> = {
  accept: { label: '接单', api: WorkOrderApi.acceptWorkOrder },
  start: { label: '开始处理', api: WorkOrderApi.startWorkOrder },
  finish: { label: '处理完成', api: WorkOrderApi.finishWorkOrder },
  close: { label: '验收关闭', api: WorkOrderApi.closeWorkOrder },
  cancel: { label: '取消', api: WorkOrderApi.cancelWorkOrder },
  reject: { label: '退回', api: WorkOrderApi.rejectWorkOrder }
}

const handleAction = async (row: WorkOrderVO, action: string) => {
  const config = actionConfig[action]
  await message.confirm(`确认${config.label}工单【${row.orderNo}】吗？`)
  await config.api({ id: row.id })
  message.success(`${config.label}成功`)
  getList()
}

/** 删除 */
const handleDelete = async (id: number) => {
  await message.delConfirm()
  await WorkOrderApi.deleteWorkOrder(id)
  message.success('删除成功')
  getList()
}

/** 查询处理人列表 */
const getUserList = async () => {
  userList.value = await getSimpleUserList()
}

/** 初始化 */
getList()
getVillageList()
getUserList()
</script>
