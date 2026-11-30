<template>
  <Dialog v-model="dialogVisible" title="合同详情" width="960px" append-to-body>
    <div v-loading="detailLoading" class="contract-detail">
      <!-- 顶部概要：合同编号 + 状态 -->
      <div class="detail-header">
        <div class="detail-header__left">
          <span class="detail-title">{{ detail.contractNo || '合同详情' }}</span>
          <span class="detail-sub">创建时间：{{ showDateTime(detail.createTime) }}</span>
        </div>
        <dict-tag
          v-if="detail.status"
          :type="DICT_TYPE.BUS_CONTRACT_STATUS"
          :value="detail.status"
        />
      </div>

      <!-- 基本信息 -->
      <el-descriptions :column="3" border>
        <el-descriptions-item label="合同名称" :span="2">
          {{ detail.contractName || '-' }}
        </el-descriptions-item>
        <el-descriptions-item label="合同类型">
          <dict-tag
            v-if="detail.contractType"
            :type="DICT_TYPE.BUS_CONTRACT_TYPE"
            :value="detail.contractType"
          />
          <span v-else>-</span>
        </el-descriptions-item>
        <el-descriptions-item label="客户">{{ detail.customerName || '-' }}</el-descriptions-item>
        <el-descriptions-item label="所属项目">{{ detail.villageName || '-' }}</el-descriptions-item>
        <el-descriptions-item label="房间">{{ detail.roomName || '-' }}</el-descriptions-item>
        <el-descriptions-item label="计租面积">
          {{ detail.rentalArea != null ? detail.rentalArea + ' ㎡' : '-' }}
        </el-descriptions-item>
        <el-descriptions-item label="签约人">{{ detail.signer || '-' }}</el-descriptions-item>
        <el-descriptions-item label="签约日期">{{ showDate(detail.signDate) }}</el-descriptions-item>
        <el-descriptions-item label="开始日期">{{ showDate(detail.startDate) }}</el-descriptions-item>
        <el-descriptions-item label="结束日期">{{ showDate(detail.endDate) }}</el-descriptions-item>
        <el-descriptions-item label="经办人">{{ detail.handlerName || '-' }}</el-descriptions-item>
        <el-descriptions-item label="审核时间">{{ showDateTime(detail.auditTime) }}</el-descriptions-item>
        <el-descriptions-item v-if="detail.rejectReason" label="驳回原因" :span="3">
          <span class="reject-reason">{{ detail.rejectReason }}</span>
        </el-descriptions-item>
        <el-descriptions-item label="备注" :span="3">{{ detail.remark || '-' }}</el-descriptions-item>
      </el-descriptions>

      <!-- 账单明细 -->
      <div class="detail-section">账单明细</div>
      <el-table :data="detail.billItems || []" border size="small">
        <el-table-column label="费用类型" min-width="150">
          <template #default="{ row }">
            {{ row.feeCategoryId ? categoryMap[row.feeCategoryId] || '-' : '-' }}
          </template>
        </el-table-column>
        <el-table-column label="账期" min-width="190">
          <template #default="{ row }">
            {{ showDate(row.billStartDate) }} ~ {{ showDate(row.billEndDate) }}
          </template>
        </el-table-column>
        <el-table-column label="付款日" width="110">
          <template #default="{ row }">{{ showDate(row.payDate) }}</template>
        </el-table-column>
        <el-table-column label="含税金额" width="120" align="right">
          <template #default="{ row }">{{ formatAmount(row.amountWithTax) }}</template>
        </el-table-column>
        <el-table-column label="不含税金额" width="120" align="right">
          <template #default="{ row }">{{ formatAmount(row.amountWithoutTax) }}</template>
        </el-table-column>
        <el-table-column label="税额" width="110" align="right">
          <template #default="{ row }">{{ formatAmount(row.taxAmount) }}</template>
        </el-table-column>
        <el-table-column label="备注" min-width="120" show-overflow-tooltip>
          <template #default="{ row }">{{ row.remark || '-' }}</template>
        </el-table-column>
      </el-table>

      <!-- 附件 -->
      <div class="detail-section">合同附件</div>
      <UploadFile v-model="fileUrls" :disabled="true" :limit="10" />
    </div>
    <template #footer>
      <el-button type="primary" plain @click="dialogVisible = false">关 闭</el-button>
    </template>
  </Dialog>
</template>

<script lang="ts" setup>
import { DICT_TYPE } from '@/utils/dict'
import { formatDate } from '@/utils/formatTime'
import { UploadFile } from '@/components/UploadFile'
import * as ContractApi from '@/api/bus/contract'
import * as BillCategoryApi from '@/api/bus/billcategory'

defineOptions({ name: 'BusContractDetail' })

const dialogVisible = ref(false) // 弹窗是否展示
const detailLoading = ref(false) // 详情加载中
const detail = ref<ContractApi.ContractVO>({}) // 详情数据
const fileUrls = ref<string[]>([]) // 附件地址
const categoryMap = ref<Record<number, string>>({}) // 费用类型 id -> 名称

/** 打开弹窗，加载详情 */
const open = async (id: number) => {
  dialogVisible.value = true
  detailLoading.value = true
  try {
    detail.value = await ContractApi.getContract(id)
    fileUrls.value = detail.value.fileUrls || []
    await loadCategoryMap()
  } finally {
    detailLoading.value = false
  }
}
defineExpose({ open }) // 提供 open 方法，用于打开弹窗

/** 加载费用类型名称映射 */
const loadCategoryMap = async () => {
  if (Object.keys(categoryMap.value).length > 0) return
  const list = (await BillCategoryApi.getBillCategoryList({})) || []
  const map: Record<number, string> = {}
  list.forEach((item: any) => {
    map[item.id] = item.name
  })
  categoryMap.value = map
}

/** 日期展示（兼容后端数组格式） */
const showDate = (value: any) => {
  if (!value) return '-'
  const val = Array.isArray(value)
    ? `${value[0]}-${String(value[1]).padStart(2, '0')}-${String(value[2]).padStart(2, '0')}`
    : value
  return formatDate(val, 'YYYY-MM-DD')
}

/** 日期时间展示（兼容后端数组格式） */
const showDateTime = (value: any) => {
  if (!value) return '-'
  const val = Array.isArray(value)
    ? `${value[0]}-${String(value[1]).padStart(2, '0')}-${String(value[2]).padStart(2, '0')} ${String(
        value[3] || 0
      ).padStart(2, '0')}:${String(value[4] || 0).padStart(2, '0')}:${String(value[5] || 0).padStart(2, '0')}`
    : value
  return formatDate(val, 'YYYY-MM-DD HH:mm:ss')
}

/** 金额格式化展示（千分位 + 两位小数） */
const formatAmount = (value: any) => {
  if (value === undefined || value === null || value === '') return '-'
  return Number(value).toLocaleString('zh-CN', {
    minimumFractionDigits: 2,
    maximumFractionDigits: 2
  })
}
</script>

<style lang="scss" scoped>
.contract-detail {
  min-height: 120px;
}

.detail-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 16px;

  &__left {
    display: flex;
    flex-direction: column;
    gap: 6px;
  }
}

.detail-title {
  font-size: 18px;
  font-weight: 600;
  color: var(--el-text-color-primary);
}

.detail-sub {
  font-size: 12px;
  color: var(--el-text-color-secondary);
}

.detail-section {
  display: flex;
  align-items: center;
  margin: 20px 0 12px;
  padding-left: 10px;
  border-left: 3px solid var(--el-color-primary);
  font-size: 14px;
  font-weight: 600;
  line-height: 16px;
  color: var(--el-text-color-primary);
}

.reject-reason {
  color: var(--el-color-danger);
}
</style>
