<template>
  <ContentWrap>
    <!-- 搜索工作栏 -->
    <el-form
      class="-mb-[15px]"
      :model="queryParams"
      ref="queryFormRef"
      :inline="true"
      label-width="68px"
    >
      <el-form-item label="建筑编号" prop="buildNumber">
        <el-input
          v-model="queryParams.buildNumber"
          placeholder="请输入建筑编号"
          clearable
          @keyup.enter="handleQuery"
          class="!w-[240px]"
        />
      </el-form-item>
      <el-form-item label="建筑名称" prop="buildName">
        <el-input
          v-model="queryParams.buildName"
          placeholder="请输入建筑名称"
          clearable
          @keyup.enter="handleQuery"
          class="!w-[240px]"
        />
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
      <el-table-column
        label="建筑名称"
        align="center"
        prop="buildName"
        width="200"
        :formatter="tableColumnEmptyPlaceholder"
        show-overflow-tooltip
      />
      <el-table-column
        label="建筑编号"
        align="center"
        prop="buildNumber"
     
        :formatter="tableColumnEmptyPlaceholder"
        show-overflow-tooltip
      />
      <el-table-column
        label="建筑面积"
        align="center"
        prop="buildArea"
     
        show-overflow-tooltip
      />
      <!-- <el-table-column
        label="可租面积"
        align="center"
        prop="rentableArea"
        width="140"
        show-overflow-tooltip
      />
      <el-table-column
        label="管理面积"
        align="center"
        prop="managementArea"
        width="140"
        show-overflow-tooltip
      /> -->
      <el-table-column label="房间总数" align="center" prop="roomCount" width="140" show-overflow-tooltip />
      <!-- <el-table-column label="出租率（%）" align="center" prop="rentalRate" width="140" show-overflow-tooltip />
      <el-table-column label="在租面积（㎡）" align="center" prop="rentInArea" width="140" show-overflow-tooltip /> -->
      <el-table-column
        label="在租合同数（份）"
        align="center"
        prop="rentInContract"
    
        show-overflow-tooltip
      />
      <el-table-column label="操作" fixed="right" >
        <template #default="scope">
          <el-button link type="primary" @click="openForm('update', scope.row.id, scope.row)">
            编辑
          </el-button>
          <el-button link type="primary" @click="openDetail(scope.row)"> 楼层管理 </el-button>
          <el-button
            link
            type="danger"
            @click="handleDelete(scope.row.id)"
            v-if="scope.row.id !== 0"
          >
            删除
          </el-button>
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

  <!-- 表单弹窗：添加/修改 -->
  <AddBuilding ref="AddBuildingRef" @success="getList" />
  <FloorList ref="FloorListRef" @success="getList" />
</template>

<script setup lang="ts">
import download from '@/utils/download'
import { BuildApi, BuildVO } from '@/api/bus/village'
import AddBuilding from '../managementCenter/AddBuilding.vue'
import FloorList from '../managementCenter/FloorList.vue'

/** 项目建筑 列表 */
defineOptions({ name: 'Build' })

// 空值占位
const tableColumnEmptyPlaceholder = (_row: any, _column: any, cellValue: any) => {
  return cellValue === null || cellValue === undefined || cellValue === '' ? '--' : cellValue
}

const message = useMessage() // 消息弹窗
const { t } = useI18n() // 国际化

const loading = ref(true) // 列表的加载中
const list = ref<BuildVO[]>([]) // 列表的数据
const total = ref(0) // 列表的总页数
const queryParams = reactive({
  pageNo: 1,
  pageSize: 10,
  buildNumber: undefined,
  buildName: undefined
})
const queryFormRef = ref() // 搜索的表单
const exportLoading = ref(false) // 导出的加载中

/** 查询列表 */
const getList = async () => {
  loading.value = true
  try {
    const data = await BuildApi.getBuildPage(queryParams)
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

/** 添加/修改操作 */
const AddBuildingRef = ref()
const openForm = (type: string, id?: number, row?: any) => {
  AddBuildingRef.value.open(type, id, row)
}

/** 楼层管理 */
const FloorListRef = ref()
const openDetail = (row: any) => {
  FloorListRef.value.open(row.id, row.villageId, row)
}

/** 删除按钮操作 */
const handleDelete = async (id: number) => {
  try {
    await message.delConfirm()
    await BuildApi.deleteBuild(id)
    message.success(t('common.delSuccess'))
    await getList()
  } catch {}
}

/** 导出按钮操作 */
const handleExport = async () => {
  try {
    await message.exportConfirm()
    exportLoading.value = true
    const data = await BuildApi.exportBuild(queryParams)
    download.excel(data, '项目建筑.xls')
  } catch {
  } finally {
    exportLoading.value = false
  }
}

/** 初始化 **/
onMounted(async () => {
  await getList()
})
</script>
