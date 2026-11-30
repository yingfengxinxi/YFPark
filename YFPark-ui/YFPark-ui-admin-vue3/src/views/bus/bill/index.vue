<template>
  <!-- 搜索区域 -->
  <ContentWrap>
    <!-- 按一级账单类型的 tab 筛选 -->
    <el-tabs v-model="activeCategory" class="bill-tabs" @tab-change="handleTabChange">
      <el-tab-pane v-for="tab in tabList" :key="tab.name" :label="tab.label" :name="tab.name" />
    </el-tabs>
    <el-form
      class="-mb-[15px]"
      :model="queryParams"
      ref="queryFormRef"
      :inline="true"
      label-width="76px"
    >
      <!-- 费用类型下拉随 tab 联动：选中一级类型 tab 后展示其子类型树，进一步精确筛选 -->
      <el-form-item label="费用类型" prop="feeCategoryId">
        <el-tree-select
          v-model="queryParams.feeCategoryId"
          :data="searchTree"
          :props="defaultProps"
          check-strictly
          node-key="id"
          clearable
          placeholder="请选择费用类型"
          class="!w-[220px]"
        />
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="请选择状态" clearable class="!w-[160px]">
          <el-option
            v-for="dict in getIntDictOptions(DICT_TYPE.BUS_BILL_STATUS)"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item label="账期" prop="billStartDate">
        <el-date-picker
          v-model="queryParams.billStartDate"
          value-format="YYYY-MM-DD"
          type="daterange"
          start-placeholder="开始日期"
          end-placeholder="结束日期"
          :default-time="[new Date('1 00:00:00'), new Date('1 23:59:59')]"
          class="!w-[260px]"
        />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" @click="handleQuery">
          <Icon icon="ep:search" class="mr-[5px]" /> 搜索
        </el-button>
        <el-button @click="resetQuery"><Icon icon="ep:refresh" class="mr-[5px]" /> 重置</el-button>
      </el-form-item>
    </el-form>
  </ContentWrap>

  <!-- 列表区域 -->
  <ContentWrap title="账单列表">
    <template #header>
      <div class="flex flex-grow items-center justify-end">
        <el-button type="primary" plain @click="openForm('create')">
          <Icon icon="ep:plus" class="mr-[5px]" /> 新增账单
        </el-button>
      </div>
    </template>
    <el-table
      v-loading="loading"
      :data="list"
      stripe
      border
      :header-cell-style="{ background: '#f5f7fa', color: '#333', fontWeight: 600 }"
    >
      <el-table-column label="费用类型" align="center" prop="feeCategoryName" min-width="120">
        <template #default="scope">
          <el-tag v-if="scope.row.feeCategoryName" effect="plain" round>
            {{ scope.row.feeCategoryName }}
          </el-tag>
          <span v-else>-</span>
        </template>
      </el-table-column>
      <el-table-column label="所属项目" align="center" prop="villageName" min-width="150" />
      <el-table-column label="房间" align="center" prop="roomName" min-width="120" />
      <el-table-column label="企业" align="center" prop="customerName" min-width="160" />
      <!-- 账期起止合并展示，减少列数更紧凑 -->
      <el-table-column label="账期" align="center" min-width="210">
        <template #default="scope">
          <span class="bill-range">{{ formatBillRange(scope.row) }}</span>
        </template>
      </el-table-column>

      <el-table-column label="状态" align="center" prop="status" min-width="100">
        <template #default="scope">
          <dict-tag :type="DICT_TYPE.BUS_BILL_STATUS" :value="scope.row.status" />
        </template>
      </el-table-column>
      <el-table-column label="备注" align="center" prop="remark" min-width="160" />
      <el-table-column
        label="创建时间"
        align="center"
        prop="createTime"
        min-width="170"
        :formatter="dateFormatter"
      />
      <el-table-column label="操作" align="center" width="300" fixed="right">
        <template #default="scope">
          <el-button link type="primary" @click="openDetail(scope.row.id)">详情</el-button>
          <!-- 未支付：确认收款；未支付/已支付：作废；仅未支付可修改 -->
          <el-button
            v-if="scope.row.status === 0"
            link
            type="success"
            @click="handleConfirm(scope.row)"
          >
            确认收款
          </el-button>
          <el-button
            v-if="scope.row.status === 0 || scope.row.status === 1"
            link
            type="warning"
            @click="handleVoid(scope.row.id)"
          >
            作废
          </el-button>
          <el-button
            v-if="scope.row.status === 0"
            link
            type="primary"
            @click="openForm('update', scope.row.id)"
          >
            修改
          </el-button>
          <!-- <el-button link type="danger" @click="handleDelete(scope.row.id)">删除</el-button> -->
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
  <BillForm ref="formRef" @success="getList" />
  <!-- 详情弹窗 -->
  <BillDetail ref="detailRef" />
  <!-- 确认收款弹窗 -->
  <BillConfirmForm ref="confirmFormRef" @success="getList" />
</template>
<script lang="ts" setup>
import { dateFormatter, dateFormatter2, formatDate } from '@/utils/formatTime'
import { DICT_TYPE, getIntDictOptions } from '@/utils/dict'
import { defaultProps, handleTree } from '@/utils/tree'
import * as BillApi from '@/api/bus/bill'
import * as BillCategoryApi from '@/api/bus/billcategory'
import BillForm from './BillForm.vue'
import BillDetail from './BillDetail.vue'
import BillConfirmForm from './BillConfirmForm.vue'

defineOptions({ name: 'BusBill' })

const message = useMessage() // 消息弹窗
const { t } = useI18n() // 国际化

const loading = ref(true) // 列表的加载中
const total = ref(0) // 列表的总页数
const list = ref<BillApi.BillVO[]>([]) // 列表的数据
const queryParams = reactive({
  pageNo: 1,
  pageSize: 10,
  feeCategoryId: undefined,
  status: undefined,
  billStartDate: []
})
const queryFormRef = ref() // 搜索的表单
const categoryTree = ref<any[]>([]) // 费用类型树（搜索下拉、tab 用）
const activeCategory = ref('all') // 当前选中的 tab：all 为全部，否则为一级类型 id 字符串

/** tab 列表：全部 + 各一级类型 */
const tabList = computed(() => [
  { name: 'all', label: '全部' },
  ...categoryTree.value.map((item: any) => ({ name: String(item.id), label: item.name }))
])

/** 费用类型下拉树：tab 选中一级类型时展示该类型及其子类型，全部时展示完整树 */
const searchTree = computed(() => {
  if (activeCategory.value === 'all') return categoryTree.value
  const node = categoryTree.value.find((item: any) => String(item.id) === activeCategory.value)
  return node ? [node] : []
})

/** 账期起止合并展示（日期统一格式化，兼容数组格式），只有一端则单独显示，都没有显示 - */
const formatBillRange = (row: BillApi.BillVO) => {
  const start = formatDate(row.billStartDate, 'YYYY-MM-DD')
  const end = formatDate(row.billEndDate, 'YYYY-MM-DD')
  if (start && end) return `${start} ~ ${end}`
  return start || end || '-'
}

/** 金额格式化展示（千分位 + 两位小数） */
const formatAmount = (value: any) => {
  if (value === undefined || value === null || value === '') return '-'
  return Number(value).toLocaleString('zh-CN', {
    minimumFractionDigits: 2,
    maximumFractionDigits: 2
  })
}

/** 查询账单分页 */
const getList = async () => {
  loading.value = true
  try {
    const params: any = { ...queryParams }
    // 未选具体子类型时，默认按当前 tab 的一级类型查询（子孙类型由后端 Service 收集）
    if (params.feeCategoryId == null && activeCategory.value !== 'all') {
      params.feeCategoryId = Number(activeCategory.value)
    }
    const data = await BillApi.getBillPage(params)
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

/** tab 切换：下拉树已随 tab 变化，清空原费用类型选择后刷新 */
const handleTabChange = () => {
  queryParams.feeCategoryId = undefined
  handleQuery()
}

/** 重置按钮操作 */
const resetQuery = () => {
  queryFormRef.value.resetFields()
  handleQuery()
}

/** 添加/修改操作 */
const formRef = ref()
const openForm = (type: string, id?: number) => {
  formRef.value.open(type, id)
}

/** 详情操作 */
const detailRef = ref()
const openDetail = (id: number) => {
  detailRef.value.open(id)
}

/** 删除按钮操作 */
const handleDelete = async (id: number) => {
  try {
    // 删除的二次确认
    await message.delConfirm()
    // 发起删除
    await BillApi.deleteBill(id)
    message.success(t('common.delSuccess'))
    // 刷新列表
    await getList()
  } catch {}
}

/** 确认收款：打开弹窗填写实际收款金额和日期 */
const confirmFormRef = ref() // 确认收款弹窗 Ref
const handleConfirm = (row: BillApi.BillVO) => {
  confirmFormRef.value.open(row)
}

/** 作废账单：仅未支付账单可操作，作废后状态变为已作废 */
const handleVoid = async (id: number) => {
  try {
    await message.confirm('确认作废该账单吗？作废后账单状态将变为已作废')
    await BillApi.voidBill(id)
    message.success(t('common.updateSuccess'))
    await getList()
  } catch {}
}

/** 初始化 **/
onMounted(async () => {
  await getList()
  // 加载费用类型树（搜索下拉、tab 用）
  const data = await BillCategoryApi.getBillCategoryList({})
  categoryTree.value = handleTree(data)
})
</script>

<style lang="scss" scoped>
/* tab 区域更紧凑，与下方搜索栏贴合 */
.bill-tabs {
  margin-bottom: 16px;

  :deep(.el-tabs__header) {
    margin-bottom: 0;
  }

  :deep(.el-tabs__item) {
    height: 38px;
    font-size: 14px;
    font-weight: 500;
  }
}

/* 账期文案使用等宽数字，视觉更整齐 */
.bill-range {
  color: var(--el-text-color-regular);
  font-variant-numeric: tabular-nums;
}

/* 金额突出显示 */
.bill-amount {
  color: var(--el-color-primary);
  font-weight: 600;
  font-variant-numeric: tabular-nums;
}
</style>
