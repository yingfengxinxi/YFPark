<template>
  <!-- 搜索 -->
  <ContentWrap>
    <el-form
      ref="queryFormRef"
      :inline="true"
      :model="queryParams"
      class="-mb-15px"
      label-width="80px"
    >
      <el-form-item label="合同编号" prop="contractNo">
        <el-input
          v-model="queryParams.contractNo"
          placeholder="请输入合同编号"
          clearable
          class="!w-200px"
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="合同名称" prop="contractName">
        <el-input
          v-model="queryParams.contractName"
          placeholder="请输入合同名称"
          clearable
          class="!w-200px"
          @keyup.enter="handleQuery"
        />
      </el-form-item>
      <el-form-item label="合同类型" prop="contractType">
        <el-select
          v-model="queryParams.contractType"
          placeholder="请选择类型"
          clearable
          class="!w-160px"
        >
          <el-option
            v-for="dict in getStrDictOptions(DICT_TYPE.BUS_CONTRACT_TYPE)"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="请选择状态" clearable class="!w-160px">
          <el-option
            v-for="dict in getStrDictOptions(DICT_TYPE.BUS_CONTRACT_STATUS)"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="客户" prop="customerId">
        <el-select
          v-model="queryParams.customerId"
          placeholder="请选择客户"
          clearable
          filterable
          class="!w-200px"
        >
          <el-option
            v-for="item in customerList"
            :key="item.id"
            :label="item.name"
            :value="item.id"
          />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button @click="handleQuery">
          <Icon class="mr-5px" icon="ep:search" /> 搜索
        </el-button>
        <el-button @click="resetQuery">
          <Icon class="mr-5px" icon="ep:refresh" /> 重置
        </el-button>
        <el-button v-hasPermi="['bus:contract:create']" plain type="primary" @click="openForm('create')">
          <Icon class="mr-5px" icon="ep:plus" /> 新增
        </el-button>
      </el-form-item>
    </el-form>
  </ContentWrap>

  <!-- 列表 -->
  <ContentWrap>
    <el-table v-loading="loading" :data="list">
      <el-table-column label="合同编号" prop="contractNo" min-width="150" />
      <el-table-column label="合同名称" prop="contractName" min-width="180" show-overflow-tooltip />
      <el-table-column label="合同类型" align="center" width="110">
        <template #default="scope">
          <dict-tag :type="DICT_TYPE.BUS_CONTRACT_TYPE" :value="scope.row.contractType" />
        </template>
      </el-table-column>
      <el-table-column label="客户" prop="customerName" min-width="150" show-overflow-tooltip />
      <el-table-column label="项目" prop="villageName" min-width="130" show-overflow-tooltip />
      <el-table-column label="房间" prop="roomName" min-width="120" />
      <el-table-column label="合同期限" min-width="200">
        <template #default="scope">
          {{ showDate(scope.row.startDate) }} ~ {{ showDate(scope.row.endDate) }}
        </template>
      </el-table-column>
      <el-table-column label="状态" align="center" width="100">
        <template #default="scope">
          <dict-tag :type="DICT_TYPE.BUS_CONTRACT_STATUS" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="操作" width="300" fixed="right">
        <template #default="scope">
          <el-button link type="primary" @click="openDetail(scope.row.id)">详情</el-button>
          <el-button
            v-if="canEdit(scope.row)"
            v-hasPermi="['bus:contract:update']"
            link
            type="primary"
            @click="openForm('update', scope.row.id)"
          >
            修改
          </el-button>
          <el-button
            v-if="canEdit(scope.row)"
            v-hasPermi="['bus:contract:update']"
            link
            type="warning"
            @click="handleSubmitAudit(scope.row)"
          >
            提交审核
          </el-button>
          <el-button
            v-if="scope.row.status === 'auditing'"
            v-hasPermi="['bus:contract:audit']"
            link
            type="success"
            @click="openAudit(scope.row.id)"
          >
            审核
          </el-button>
          <el-button
            v-if="scope.row.status === 'effective'"
            v-hasPermi="['bus:contract:update']"
            link
            type="warning"
            @click="handleSimpleAction(scope.row, expireContract, '标记到期')"
          >
            标记到期
          </el-button>
          <el-button
            v-if="scope.row.status === 'effective'"
            v-hasPermi="['bus:contract:update']"
            link
            type="danger"
            @click="handleSimpleAction(scope.row, voidContract, '作废')"
          >
            作废
          </el-button>
          <el-button
            v-if="scope.row.status === 'effective'"
            v-hasPermi="['bus:contract:update']"
            link
            type="danger"
            @click="handleSimpleAction(scope.row, terminateContract, '退租')"
          >
            退租
          </el-button>
          <el-button
            v-if="['effective', 'expired', 'terminated'].includes(scope.row.status)"
            v-hasPermi="['bus:contract:create']"
            link
            type="primary"
            @click="handleRenew(scope.row)"
          >
            续签
          </el-button>
          <el-button
            v-if="canEdit(scope.row)"
            v-hasPermi="['bus:contract:delete']"
            link
            type="danger"
            @click="handleDelete(scope.row)"
          >
            删除
          </el-button>
        </template>
      </el-table-column>
    </el-table>
    <Pagination
      v-model:limit="queryParams.pageSize"
      v-model:page="queryParams.pageNo"
      :total="total"
      @pagination="getList"
    />
  </ContentWrap>

  <!-- 表单、详情、审核弹窗 -->
  <ContractForm ref="formRef" @success="getList" />
  <ContractDetail ref="detailRef" />
  <ContractAuditForm ref="auditRef" @success="getList" />
</template>

<script lang="ts" setup>
import { ElMessageBox } from 'element-plus'
import { DICT_TYPE, getStrDictOptions } from '@/utils/dict'
import { formatDate } from '@/utils/formatTime'
import { CustomerApi } from '@/api/bus/customer'
import * as ContractApi from '@/api/bus/contract'
import {
  deleteContract,
  expireContract,
  terminateContract,
  voidContract
} from '@/api/bus/contract'
import ContractForm from './ContractForm.vue'
import ContractDetail from './ContractDetail.vue'
import ContractAuditForm from './ContractAuditForm.vue'

defineOptions({ name: 'BusContract' })

const message = useMessage() // 消息弹窗
const loading = ref(true) // 列表加载中
const list = ref<any[]>([]) // 列表数据
const total = ref(0) // 总条数
const customerList = ref<any[]>([]) // 客户下拉
const queryParams = reactive({
  pageNo: 1,
  pageSize: 10,
  contractNo: undefined,
  contractName: undefined,
  contractType: undefined,
  status: undefined,
  customerId: undefined
})
const queryFormRef = ref() // 查询表单 Ref
const formRef = ref() // 表单弹窗 Ref
const detailRef = ref() // 详情弹窗 Ref
const auditRef = ref() // 审核弹窗 Ref

/** 查询列表 */
const getList = async () => {
  loading.value = true
  try {
    const data = await ContractApi.getContractPage(queryParams)
    list.value = data.list || []
    total.value = data.total || 0
  } finally {
    loading.value = false
  }
}

/** 搜索 */
const handleQuery = () => {
  queryParams.pageNo = 1
  getList()
}

/** 重置搜索 */
const resetQuery = () => {
  queryFormRef.value?.resetFields()
  handleQuery()
}

/** 日期展示（兼容后端数组格式） */
const showDate = (value: any) => {
  if (!value) return '-'
  const val = Array.isArray(value)
    ? `${value[0]}-${String(value[1]).padStart(2, '0')}-${String(value[2]).padStart(2, '0')}`
    : value
  return formatDate(val, 'YYYY-MM-DD')
}

/** 草稿、已驳回可编辑 */
const canEdit = (row: any) => ['draft', 'rejected'].includes(row.status)

/** 打开表单 */
const openForm = (type: string, id?: number) => {
  formRef.value.open(type, id)
}

/** 打开详情 */
const openDetail = (id: number) => {
  detailRef.value.open(id)
}

/** 打开审核弹窗 */
const openAudit = (id: number) => {
  auditRef.value.open(id)
}

/** 提交审核 */
const handleSubmitAudit = async (row: any) => {
  await ElMessageBox.confirm(`确认提交合同【${row.contractNo}】审核吗？`, '提示', { type: 'warning' })
  await ContractApi.submitContractAudit(row.id)
  message.success('提交成功')
  await getList()
}

/** 通用状态操作（标记到期/作废/退租） */
const handleSimpleAction = async (
  row: any,
  action: (id: number) => Promise<any>,
  label: string
) => {
  await ElMessageBox.confirm(`确认${label}合同【${row.contractNo}】吗？`, '提示', { type: 'warning' })
  await action(row.id)
  message.success(`${label}成功`)
  await getList()
}

/** 续签 */
const handleRenew = async (row: any) => {
  await ElMessageBox.confirm(`确认续签合同【${row.contractNo}】吗？将复制为新草稿合同`, '提示', {
    type: 'warning'
  })
  const newId = await ContractApi.renewContract(row.id)
  message.success('续签成功，已生成新草稿合同')
  await getList()
  openForm('update', newId)
}

/** 删除 */
const handleDelete = async (row: any) => {
  await ElMessageBox.confirm(`确认删除合同【${row.contractNo}】吗？`, '提示', { type: 'warning' })
  await deleteContract(row.id)
  message.success('删除成功')
  await getList()
}

/** 初始化 */
onMounted(async () => {
  await getList()
  customerList.value = (await CustomerApi.getCustomerSimpleList()) || []
})
</script>
