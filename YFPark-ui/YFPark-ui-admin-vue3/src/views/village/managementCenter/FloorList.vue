<template>
  <!-- 楼层管理 -->
  <el-drawer v-model="visible" direction="rtl" size="900px" :title="title">
    <div>
      <div class="flex justify-between">
        楼层管理
        <el-button type="primary" @click="AddFloorClick()">
          <Icon class="mr-[5px]" icon="ep:plus" />添加楼层
        </el-button>
      </div>
      <el-table
        :data="list"
        border
        class="m-t-[20px]"
        v-loading="formLoading"
        :header-cell-style="{ fontSize: '14px', color: '#000000d9', fontWeight: 'initial' }"
      >
        <el-table-column label="Date" prop="layerNumber">
          <template #header>
            楼层数字编号
            <el-tooltip
              content="用于楼层列表进行排序，以及未来智能设备等第三方对接使用。地下室使用负数表示"
              placement="top"
            >
              <Icon icon="fa:question-circle-o" />
            </el-tooltip>
          </template>
        </el-table-column>
        <el-table-column label="楼层名称" prop="layerName" />
        <el-table-column label="顺序" prop="sort" />
        <el-table-column label="操作">
          <template #default="scope">
            <el-button link size="small" type="primary" @click="editFloor(scope.row)">
              编辑
            </el-button>
            <el-button
              link
              size="small"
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
      <AddFloor ref="AddFloorRef" @success="initData" />
    </div>
  </el-drawer>
</template>
<script setup lang="ts">
import { FloorApi } from '@/api/bus/village/floor'
import AddFloor from './AddFloor.vue'

defineOptions({ name: 'FloorList' })

const message = useMessage() // 消息弹窗
const { t } = useI18n() // 国际化

const visible = ref(false)
const title = ref('楼层管理')
const formLoading = ref(false)
const total = ref(0)
const list = ref<any[]>([])
const queryParams = reactive({
  pageNo: 1,
  pageSize: 10,
  buildId: undefined as number | undefined,
  villageId: undefined as number | undefined
})
const buildInfo = ref<any>({})

/** 打开抽屉 */
const open = (id?: number, village?: number, form?: any) => {
  visible.value = true
  queryParams.buildId = id
  queryParams.villageId = village
  buildInfo.value = form || {}
  title.value = (buildInfo.value.buildName || '') + ' - 楼层管理'
  getList()
}

const emit = defineEmits(['success'])
const AddFloorRef = ref()
const AddFloorClick = () => {
  AddFloorRef.value.open('create', queryParams.villageId, queryParams.buildId, '')
}

const editFloor = (row: any) => {
  AddFloorRef.value.open(
    'update',
    queryParams.villageId,
    queryParams.buildId,
    JSON.parse(JSON.stringify(row))
  )
}

const getList = async () => {
  try {
    formLoading.value = true
    const data = await FloorApi.getlayerPage(queryParams)
    list.value = data.list
    total.value = data.total
  } finally {
    formLoading.value = false
  }
}

/** 删除按钮操作 */
const handleDelete = async (id: number) => {
  try {
    await message.delConfirm()
    await FloorApi.deletelayer(id)
    message.success(t('common.delSuccess'))
    await getList()
  } catch {}
}

// 更新
const initData = () => {
  emit('success', 'create')
  getList()
}

defineExpose({ open }) // 提供 open 方法，用于打开弹窗
</script>
