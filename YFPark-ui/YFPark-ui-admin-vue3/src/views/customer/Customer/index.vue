<template>
  <ContentWrap>
    <!-- 搜索工作栏 -->
    <el-form class="-mb-[15px]" :model="queryParams" ref="queryFormRef" :inline="true" label-width="76px">
      <el-form-item label="企业名称" prop="name">
        <el-input
          v-model="queryParams.name"
          placeholder="请输入企业名称"
          clearable
          @keyup.enter="handleQuery"
          class="!w-[200px]"
        />
      </el-form-item>
      <el-form-item label="园区" prop="villageId">
        <el-select
          v-model="queryParams.villageId"
          placeholder="请选择园区"
          clearable
          class="!w-[200px]"
        >
          <el-option v-for="item in villageList" :key="item.id" :label="item.name" :value="item.id" />
        </el-select>
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="请选择状态" clearable class="!w-[200px]">
          <el-option
            v-for="dict in statusList"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button @click="handleQuery"><Icon icon="ep:search" class="mr-[5px]" /> 搜索</el-button>
        <el-button @click="resetQuery"><Icon icon="ep:refresh" class="mr-[5px]" /> 重置</el-button>
        <el-button type="primary" plain @click="openForm('create')">
          <Icon icon="ep:plus" class="mr-[5px]" /> 新增
        </el-button>
      </el-form-item>
    </el-form>
  </ContentWrap>

  <!-- 列表 -->
  <ContentWrap>
    <el-table v-loading="loading" :data="list" :stripe="true" :show-overflow-tooltip="true">
      <el-table-column label="企业名称" align="center" prop="name" min-width="180" />
      <el-table-column label="企业简称" align="center" prop="shortName" min-width="120" />
      <el-table-column label="所属园区" align="center" prop="villageName" min-width="140" />
      <el-table-column label="信用代码" align="center" prop="creditCode" min-width="180" />
      <el-table-column label="法人" align="center" prop="legalPerson" min-width="100" />
      <el-table-column label="主联系人" align="center" prop="contactPerson" min-width="100" />
      <el-table-column label="联系人电话" align="center" prop="contactMobile" min-width="130" />
      <el-table-column label="状态" align="center" prop="status" width="100">
        <template #default="scope">
          <el-tag :type="scope.row.status === 0 ? 'success' : 'danger'">
            {{ scope.row.status === 0 ? '启用' : '禁用' }}
          </el-tag>
        </template>
      </el-table-column>
      <el-table-column
        label="创建时间"
        align="center"
        prop="createTime"
        :formatter="dateFormatter"
        width="180"
      />
      <el-table-column label="操作" align="center" fixed="right" width="200">
        <template #default="scope">
          <el-button link type="primary" @click="openDetail(scope.row.id)">详情</el-button>
          <el-button link type="primary" @click="openForm('update', scope.row.id)">编辑</el-button>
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
  <CustomerForm ref="formRef" @success="getList" />
  <!-- 详情弹窗 -->
  <CustomerDetail ref="detailRef" />
</template>

<script setup lang="ts">
import { dateFormatter } from '@/utils/formatTime'
import { CustomerApi, CustomerVO } from '@/api/bus/customer'
import { BuildApi } from '@/api/bus/village'
import CustomerForm from './CustomerForm.vue'
import CustomerDetail from './CustomerDetail.vue'

defineOptions({ name: 'Customer' })

const message = useMessage()
const loading = ref(true)
const list = ref<CustomerVO[]>([])
const total = ref(0)
const villageList = ref<any[]>([])
const queryParams = reactive({
  pageNo: 1,
  pageSize: 10,
  name: undefined,
  villageId: undefined,
  status: undefined
})
const queryFormRef = ref()

// 状态：0 启用 1 禁用
const statusList = [
  { label: '启用', value: 0 },
  { label: '禁用', value: 1 }
]

/** 查询列表 */
const getList = async () => {
  loading.value = true
  try {
    const data = await CustomerApi.getCustomerPage(queryParams)
    list.value = data.list
    total.value = data.total
  } finally {
    loading.value = false
  }
}

/** 搜索按钮操作 */
const handleQuery = () => {
  queryParams.pageNo = 1
  getList()
}

/** 重置按钮操作 */
const resetQuery = () => {
  queryFormRef.value.resetFields()
  handleQuery()
}

/** 打开弹窗 */
const formRef = ref()
const openForm = (type: string, id?: number) => {
  formRef.value.open(type, id)
}
const detailRef = ref()
const openDetail = (id: number) => {
  detailRef.value.open(id)
}

/** 删除按钮操作 */
const handleDelete = async (id: number) => {
  try {
    await message.delConfirm()
    await CustomerApi.deleteCustomer(id)
    message.success('删除成功')
    await getList()
  } catch {}
}

/** 初始化 */
const init = async () => {
  villageList.value = await BuildApi.getVillageList({})
  await getList()
}
init()
</script>
