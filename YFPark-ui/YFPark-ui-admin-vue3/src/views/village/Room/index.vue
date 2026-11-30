<template>
  <ContentWrap>
    <!-- 搜索工作栏 -->
    <el-form
      class="-mb-[15px]"
      :model="queryParams"
      ref="queryFormRef"
      :inline="true"
      label-width="76px"
    >
      <el-form-item label="房间编号" prop="roomNumber">
        <el-input
          v-model="queryParams.roomNumber"
          placeholder="请输入房间编号"
          clearable
          @keyup.enter="handleQuery"
          class="!w-[200px]"
        />
      </el-form-item>
      <el-form-item label="房间名称" prop="roomName">
        <el-input
          v-model="queryParams.roomName"
          placeholder="请输入房间名称"
          clearable
          @keyup.enter="handleQuery"
          class="!w-[200px]"
        />
      </el-form-item>
      <el-form-item label="所属楼栋" prop="buildId">
        <el-select v-model="queryParams.buildId" placeholder="请选择楼栋" clearable class="!w-[200px]">
          <el-option v-for="item in buildList" :key="item.id" :label="item.buildName" :value="item.id" />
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
      <el-table-column label="房间编号" align="center" prop="roomNumber" min-width="140" />
      <el-table-column label="房间名称" align="center" prop="roomName" min-width="160" />
      <el-table-column label="所属楼栋" align="center" prop="buildName" min-width="160" />
      <el-table-column label="所属楼层" align="center" prop="layerName" min-width="120" />
      <el-table-column label="建筑面积(㎡)" align="center" prop="buildArea" width="130" />
      <!-- <el-table-column label="计租面积(㎡)" align="center" prop="rentalArea" width="130" /> -->
      <el-table-column label="房间状态" align="center" prop="roomStatus" width="110">
        <template #default="scope">
          <span class="room-status">
            <i
              class="room-status__dot"
              :style="{ backgroundColor: getRoomStatusColor(scope.row.roomStatus) }"
            ></i>
            <span class="room-status__text">{{ getRoomStatusText(scope.row.roomStatus) }}</span>
          </span>
        </template>
      </el-table-column>
      <el-table-column label="排序" align="center" prop="sort" width="80" />
      <el-table-column label="状态" align="center" prop="status" width="110">
        <template #default="scope">
          <!-- 直接切换启用/停用 -->
          <el-switch
            v-model="scope.row.status"
            :active-value="1"
            :inactive-value="0"
            active-text="启用"
            inactive-text="停用"
            inline-prompt
            :loading="statusLoadingId === scope.row.id"
            @change="handleStatusChange(scope.row)"
          />
        </template>
      </el-table-column>
      <el-table-column label="操作" fixed="right" min-width="140">
        <template #default="scope">
          <el-button link type="primary" @click="openForm('update', scope.row)">编辑</el-button>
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
  <el-dialog v-model="formVisible" :title="formTitle" width="700px" :close-on-click-modal="false">
    <el-form ref="formRef" :model="formData" :rules="formRules" label-width="100px" v-loading="formLoading">
      <el-row :gutter="20">
        <el-col :span="12">
          <el-form-item label="房间编号" prop="roomNumber">
            <el-input v-model="formData.roomNumber" placeholder="请输入房间编号" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="房间名称" prop="roomName">
            <el-input v-model="formData.roomName" placeholder="请输入房间名称" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="所属楼栋" prop="buildId">
            <el-select
              v-model="formData.buildId"
              placeholder="请选择楼栋"
              clearable
              class="!w-[100%]"
              @change="handleBuildChange"
            >
              <el-option v-for="item in buildList" :key="item.id" :label="item.buildName" :value="item.id" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="所属楼层" prop="layerId">
            <el-select
              v-model="formData.layerId"
              :placeholder="formData.buildId ? '请选择楼层' : '请先选择楼栋'"
              :disabled="!formData.buildId"
              clearable
              class="!w-[100%]"
            >
              <el-option v-for="item in layerList" :key="item.id" :label="item.layerName" :value="item.id" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="建筑面积" prop="buildArea">
            <el-input type="number" v-model="formData.buildArea" placeholder="请输入...">
              <template #append>㎡</template>
            </el-input>
          </el-form-item>
        </el-col>
        <!-- <el-col :span="12">
          <el-form-item label="套内面积" prop="insideArea">
            <el-input type="number" v-model="formData.insideArea" placeholder="请输入...">
              <template #append>㎡</template>
            </el-input>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="计租面积" prop="rentalArea">
            <el-input type="number" v-model="formData.rentalArea" placeholder="请输入...">
              <template #append>㎡</template>
            </el-input>
          </el-form-item>
        </el-col> -->
        <el-col :span="12">
          <el-form-item label="房间状态" prop="roomStatus">
            <el-select v-model="formData.roomStatus" placeholder="请选择房间状态" class="!w-[100%]">
              <el-option label="空置" :value="10" />
              <el-option label="已预订" :value="20" />
              <el-option label="出租中" :value="30" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="排序" prop="sort">
            <el-input v-model="formData.sort" type="number" placeholder="排序值越大越靠前" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="数据状态" prop="status">
            <el-radio-group v-model="formData.status">
              <el-radio :value="1">启用</el-radio>
              <el-radio :value="0">停用</el-radio>
            </el-radio-group>
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>
    <template #footer>
      <el-button @click="formVisible = false">取消</el-button>
      <el-button type="primary" :loading="formLoading" @click="submitForm">保存</el-button>
    </template>
  </el-dialog>
</template>

<script setup lang="ts">
import { RoomApi, RoomVO } from '@/api/bus/village/room'
import { BuildApi } from '@/api/bus/village'
import { FloorApi } from '@/api/bus/village/floor'

defineOptions({ name: 'Room' })

const message = useMessage() // 消息弹窗
const { t } = useI18n() // 国际化

const loading = ref(true) // 列表的加载中
const list = ref<RoomVO[]>([]) // 列表数据
const total = ref(0) // 总条数
const buildList = ref<any[]>([]) // 楼栋列表
const queryParams = reactive({
  pageNo: 1,
  pageSize: 10,
  roomNumber: undefined,
  roomName: undefined,
  buildId: undefined
})
const queryFormRef = ref()

/** 房间状态文案 */
const getRoomStatusText = (status?: number) => {
  if (status === undefined || status === null) return '--'
  if (status < 20) return '空置'
  if (status < 30) return '已预订'
  return '出租中'
}

/** 房间状态圆点颜色：沿用 Element Plus 语义色，浅色展示更贴合系统风格 */
const getRoomStatusColor = (status?: number) => {
  if (status === undefined || status === null) return '#c0c4cc'
  if (status < 20) return '#67c23a'
  if (status < 30) return '#e6a23c'
  return '#f56c6c'
}

/** 切换启用/停用 */
const statusLoadingId = ref<number>()
const handleStatusChange = async (row: RoomVO) => {
  const text = row.status === 1 ? '启用' : '停用'
  try {
    await message.confirm(`确认${text}房间「${row.roomName}」吗？`)
  } catch {
    // 取消时回滚开关状态
    row.status = row.status === 1 ? 0 : 1
    return
  }
  statusLoadingId.value = row.id
  try {
    await RoomApi.updateRoom(row)
    message.success(`已${text}`)
  } catch {
    // 失败时回滚
    row.status = row.status === 1 ? 0 : 1
  } finally {
    statusLoadingId.value = undefined
  }
}

/** 查询列表 */
const getList = async () => {
  loading.value = true
  try {
    const data = await RoomApi.getRoomPage(queryParams)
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

/** 查询楼栋列表 */
const getBuildList = async () => {
  buildList.value = await BuildApi.getBuildList({})
}

/** 查询楼栋下楼层 */
const layerList = ref<any[]>([])
const getLayerList = async (buildId?: number) => {
  if (!buildId) {
    layerList.value = []
    return
  }
  const data = await FloorApi.getlayerPage({ pageNo: 1, pageSize: 100, buildId })
  layerList.value = data.list
}

// ========== 表单 ==========
const formVisible = ref(false)
const formTitle = ref('')
const formType = ref('') // create - 新增；update - 修改
const formLoading = ref(false)
const formRef = ref()
const formData = ref<RoomVO>({})

const formRules = reactive({
  roomNumber: [{ required: true, message: '房间编号不能为空', trigger: 'blur' }],
  roomName: [{ required: true, message: '房间名称不能为空', trigger: 'blur' }],
  status: [{ required: true, message: '数据状态不能为空', trigger: 'change' }]
})

/** 打开表单 */
const openForm = async (type: string, row?: RoomVO) => {
  formType.value = type
  formVisible.value = true
  formData.value = { sort: 0, roomStatus: 10, status: 1 }
  await getLayerList(row?.buildId)
  if (type === 'create') {
    formTitle.value = '新增房间'
  } else {
    formTitle.value = '编辑房间'
    formData.value = { ...row }
  }
  formRef.value?.clearValidate()
}

/** 楼栋变更时清空楼层并重新加载 */
const handleBuildChange = (buildId?: number) => {
  formData.value.layerId = undefined
  getLayerList(buildId)
}

/** 提交表单 */
const submitForm = async () => {
  await formRef.value.validate()
  formLoading.value = true
  try {
    const data = { ...formData.value }
    // 补齐楼栋所属园区
    const build = buildList.value.find((item) => item.id === data.buildId)
    if (build) data.villageId = build.villageId
    if (formType.value === 'create') {
      await RoomApi.createRoom(data)
      message.success(t('common.createSuccess'))
    } else {
      await RoomApi.updateRoom(data)
      message.success(t('common.updateSuccess'))
    }
    formVisible.value = false
    await getList()
  } finally {
    formLoading.value = false
  }
}

/** 删除按钮操作 */
const handleDelete = async (id: number) => {
  try {
    await message.delConfirm()
    await RoomApi.deleteRoom(id)
    message.success(t('common.delSuccess'))
    await getList()
  } catch {}
}

/** 初始化 */
onMounted(async () => {
  await getBuildList()
  await getList()
})
</script>

<style lang="scss" scoped>
/* 房间状态：小圆点 + 常规文字，精致且不抢视觉 */
.room-status {
  display: inline-flex;
  align-items: center;
  gap: 6px;

  &__dot {
    width: 6px;
    height: 6px;
    border-radius: 50%;
    flex-shrink: 0;
  }

  &__text {
    font-size: 13px;
    color: var(--el-text-color-regular);
  }
}
</style>
