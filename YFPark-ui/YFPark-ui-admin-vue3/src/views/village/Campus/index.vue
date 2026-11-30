<template>
  <ContentWrap>
    <!-- 搜索工作栏 -->
    <el-form class="-mb-[15px]" :model="queryParams" ref="queryFormRef" :inline="true" label-width="68px"
      @submit.prevent="handleQuery()">
      <el-form-item label="项目名称" prop="name">
        <el-input v-model="queryParams.name" placeholder="请输入项目名称" clearable @keyup.enter="handleQuery"
          class="!w-[240px]" />
      </el-form-item>
      <el-form-item>
        <el-button @click="handleQuery">
          <Icon icon="ep:search" class="mr-[5px]" /> 搜索
        </el-button>
        <el-button @click="resetQuery">
          <Icon icon="ep:refresh" class="mr-[5px]" /> 重置
        </el-button>
        <el-button type="primary" plain @click="openForm('create')">
          <Icon icon="ep:plus" class="mr-[5px]" /> 新建园区
        </el-button>
      </el-form-item>
    </el-form>
  </ContentWrap>

  <!-- 列表 -->
  <ContentWrap>
    <el-table v-loading="loading" :data="list" :show-overflow-tooltip="true">
      <el-table-column label="园区名称" prop="name" />
      <el-table-column label="所属地区" prop="districtTxt" show-overflow-tooltip />
      <el-table-column label="详细地址" prop="address" show-overflow-tooltip />
      <el-table-column label="管理面积（㎡）" prop="managementArea" />
      <el-table-column label="总房源数量（间）" prop="roomCount" />
      <el-table-column label="操作" align="center">
        <template #default="scope">
          <!-- <el-button
            link
            type="primary"
            @click="openForm('update', scope.row.id)"
          >
            编辑
          </el-button> -->
          <el-button link type="primary" @click="openDetail('query', scope.row.id)">
            详情
          </el-button>
          <el-button link type="danger" @click="handleDelete(scope.row.id)"
            v-if="scope.row.id !== 0">
            删除
          </el-button>
        </template>
      </el-table-column>
    </el-table>
    <!-- 分页 -->
    <Pagination :total="total" v-model:page="queryParams.pageNo" v-model:limit="queryParams.pageSize"
      @pagination="getList" />
  </ContentWrap>

  <!-- 表单弹窗：添加/修改 -->
  <Detail ref="DetailRef" @success="initData" />
  <EditGarden ref="EditGardenRef" @success="initData" />
</template>

<script setup lang="ts">
import { villageApi, type villageVO } from '@/api/bus/Campus'
import Detail from './Detail.vue'
import EditGarden from '../managementCenter/EditGarden.vue'

/** 社区 列表 */
defineOptions({ name: 'Village' })

const message = useMessage() // 消息弹窗
const { t } = useI18n() // 国际化

const loading = ref(true) // 列表的加载中
const list = ref<villageVO[]>([]) // 列表的数据
const total = ref(0) // 列表的总页数
// 统计查询参数
const projectManageQuery = reactive({})
const queryParams = reactive({
  pageNo: 1,
  pageSize: 10,
  name: undefined
})
const queryFormRef = ref() // 搜索的表单
const projectManage = ref<any>({})
/** 查询列表 */
const getList = async () => {
  loading.value = true
  try {
    const data = await villageApi.getvillagePage(queryParams)
    list.value = data.list
    total.value = data.total
  } finally {
    loading.value = false
  }
}

/** 查询统计 */
const getProjectManage = async () => {
  loading.value = true
  try {
    const data = await villageApi.projectManage(projectManageQuery)
    projectManage.value = data
  } finally {
    loading.value = false
  }
}

const initData = async () => {
  await getProjectManage()
  await getList()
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

/** 添加/修改操作 */
const EditGardenRef = ref()
const openForm = (type: string) => {
  EditGardenRef.value.open(type)
}
const DetailRef = ref()
const openDetail = (type: string, id?: number) => {
  DetailRef.value.open(type, id)
}

/** 删除按钮操作 */
const handleDelete = async (id: number) => {
  try {
    // 删除的二次确认
    await message.delConfirm()
    // 发起删除
    await villageApi.deletevillage(id)
    message.success(t('common.delSuccess'))
    // 刷新列表
    await getList()
  } catch { }
}

/** 初始化 **/
onMounted(() => {
  initData()
})
</script>
