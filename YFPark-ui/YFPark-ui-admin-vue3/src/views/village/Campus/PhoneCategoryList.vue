<template>
  <el-drawer v-model="dialogVisible" size="760px" :title="dialogTitle">
    <el-alert
      title="将展示在用户移动端的'常用电话'页面。如果项目不使用用户移动端，则无需添加。"
      type="info"
      closable
      class="custom-alert !m-b-10px"
    />

    <ContentWrap>
      <!-- 搜索工作栏 -->
      <el-form
        class="-mb-15px"
        :model="queryParams"
        ref="queryFormRef"
        :inline="true"
        label-width="55px"
      >
        <el-form-item label="联系人" prop="name">
          <el-input
            v-model="queryParams.name"
            placeholder="请输入联系人"
            clearable
            @keyup.enter="handleQuery"
            class="!w-100px"
          />
        </el-form-item>
        <el-form-item label="号码" prop="phone">
          <el-input
            v-model="queryParams.phone"
            placeholder="请输入号码"
            clearable
            @keyup.enter="handleQuery"
            class="!w-100px"
          />
        </el-form-item>

        <el-form-item>
          <el-button @click="handleQuery">
            <Icon icon="ep:search" class="mr-5px" /> 搜索
          </el-button>
          <el-button @click="resetQuery">
            <Icon icon="ep:refresh" class="mr-5px" /> 重置
          </el-button>
          <el-button
            type="primary"
            @click="openForm('create')"
          >
            <Icon icon="ep:plus" class="mr-5px" /> 新增
          </el-button>
        </el-form-item>
      </el-form>
    </ContentWrap>
    <!-- 列表 -->
    <ContentWrap>
      <el-table v-loading="loading" :data="list" :stripe="true" :show-overflow-tooltip="true">
        <el-table-column label="联系人" align="center" prop="name" />
        <el-table-column label="号码" align="center" prop="phone" />
        <el-table-column label="绑定园区" align="center" prop="villageNames" />
        <el-table-column  width="100px" label="状态" align="center" prop="status">
          <template #default="scope">
            <!-- <dict-tag :type="DICT_TYPE.COMMON_STATUS" :value="scope.row.status" /> -->
            <el-switch
              v-model="scope.row.status"
              @change="statusChange(scope.row)"
              active-color="#13ce66"
              active-value="0"
              inactive-value="1"
            />
          </template>
        </el-table-column>
        <el-table-column
          label="创建时间"
          align="center"
          prop="createTime"
          :formatter="dateFormatter"
          width="160px"
        />
        <el-table-column label="操作" align="center">
          <template #default="scope">
            <el-button
              link
              type="primary"
              @click="openForm('update', scope.row.id)"
            >
              编辑
            </el-button>
            <el-button
              link
              type="danger"
              @click="handleDelete(scope.row.id)"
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
  </el-drawer>
  <!-- 表单弹窗：添加/修改 -->
  <PhoneCategoryForm ref="formRef" @success="getList" />
  <!-- 号码添加/修改 -->
  <VillagePhoneForm @success="getList" />
</template>

<script setup lang="ts">
import { dateFormatter } from '@/utils/formatTime'
import PhoneCategoryForm from './PhoneCategoryForm.vue'
import VillagePhoneForm from './VillagePhoneForm.vue'
import { commonPhoneApi, VO } from '@/api/bus/commonPhone'
/** 项目电话类型 列表 */
defineOptions({ name: 'PhoneCategory' })

const message = useMessage() // 消息弹窗
const { t } = useI18n() // 国际化

const dialogVisible = ref(false) // 弹窗的是否展示
const dialogTitle = ref('项目常用电话') // 弹窗的标题
const loading = ref(true) // 列表的加载中
const list = ref([]) // 列表的数据
const total = ref(0) // 列表的总页数
const queryParams = reactive({
  pageNo: 1,
  pageSize: 10,
  type: undefined,
  name: undefined,
  phone: undefined,
  status: undefined,
  villageId: undefined as number | undefined,
  createTime: []
})
const villageName = ref<string | undefined>(undefined)
const queryFormRef = ref() // 搜索的表单
const statusChange = async (row: VO) => {
  try {
    // 修改状态的二次确认
    const text = row.status === '0' ? '启用' : '停用'
    await message.confirm('确认要"' + text + '""吗?')
    // 发起修改状态
    const data = row as unknown as VO
    await commonPhoneApi.update(data)
    // 刷新列表
    await getList()
  } catch {
    // 取消后，进行恢复按钮
    row.status = row.status === '0' ? '1' : '0'
  }
}
/** 查询列表 */
const getList = async () => {
  loading.value = true
  try {
    const data = await commonPhoneApi.getPage(queryParams)
    console.log(data,'data')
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
const open = async (id?: number,name?: string) => {
  console.log(id,name,'name')
  dialogVisible.value = true
  queryParams.villageId = id
  villageName.value = name
  getList()
}
/** 添加/修改操作 */
const formRef = ref()
const openForm = (type: string, id?: number) => {
  formRef.value.open(type, id, queryParams.villageId, villageName.value)
}
/** 删除按钮操作 */
const handleDelete = async (id: number) => {
  try {
    // 删除的二次确认
    await message.delConfirm()
    // 发起删除
    await commonPhoneApi.delete(id)
    message.success(t('common.delSuccess'))
    // 刷新列表
    await getList()
  } catch {}
}

defineEmits(['success']) // 定义 success 事件，用于操作成功后的回调

defineExpose({ open }) // 提供 open 方法，用于打开弹窗
/** 初始化 **/
onMounted(() => {})
</script>
<style lang="scss" scoped>
.custom-alert {
  background-color: #f0f9ff;
  border: 1px solid #a3d6ff;
  color: #000000d9; /* 如果需要也可以改变文字颜色 */
  padding-right: 30px;
}
</style>
