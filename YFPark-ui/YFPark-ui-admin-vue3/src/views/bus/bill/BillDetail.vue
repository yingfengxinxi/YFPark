<template>
  <Dialog v-model="dialogVisible" title="账单详情" width="760">
    <div v-loading="detailLoading" class="bill-detail">
      <!-- 顶部概要：费用类型 + 状态 -->
      <div class="detail-header">
        <div class="detail-header__left">
          <span class="detail-title">{{ detail.feeCategoryName || '账单详情' }}</span>
          <span class="detail-sub">创建时间：{{ formatDate(detail.createTime) || '-' }}</span>
        </div>
        <dict-tag
          v-if="detail.status !== undefined && detail.status !== null"
          :type="DICT_TYPE.BUS_BILL_STATUS"
          :value="detail.status"
        />
        <el-tag v-else effect="plain" round>-</el-tag>
      </div>

      <!-- 金额概要卡片 -->
      <div class="amount-cards">
        <div class="amount-card amount-card--primary">
          <div class="amount-card__label">应付含税金额(元)</div>
          <div class="amount-card__value">{{ formatAmount(detail.amountWithTax) }}</div>
        </div>
        <div class="amount-card">
          <div class="amount-card__label">不含税金额(元)</div>
          <div class="amount-card__value">{{ formatAmount(detail.amountWithoutTax) }}</div>
        </div>
        <div class="amount-card">
          <div class="amount-card__label">税额(元)</div>
          <div class="amount-card__value">{{ formatAmount(detail.taxAmount) }}</div>
        </div>
        <div class="amount-card amount-card--primary">
          <div class="amount-card__label">实际收款金额(元)</div>
          <div class="amount-card__value">{{ formatAmount(detail.actualAmount) }}</div>
        </div>
      </div>

      <!-- 明细信息 -->
      <el-descriptions :column="2" border>
        <el-descriptions-item label="所属项目">
          {{ detail.villageName || '-' }}
        </el-descriptions-item>
        <el-descriptions-item label="房间">
          {{ detail.roomName || '-' }}
        </el-descriptions-item>
        <el-descriptions-item label="企业">
          {{ detail.customerName || '-' }}
        </el-descriptions-item>
        <el-descriptions-item label="账期开始">
          {{ formatDate(detail.billStartDate, 'YYYY-MM-DD') || '-' }}
        </el-descriptions-item>
        <el-descriptions-item label="账期结束">
          {{ formatDate(detail.billEndDate, 'YYYY-MM-DD') || '-' }}
        </el-descriptions-item>
        <el-descriptions-item label="付款日">
          {{ formatDate(detail.payDate, 'YYYY-MM-DD') || '-' }}
        </el-descriptions-item>
        <el-descriptions-item label="实际收款日期">
          {{ formatDate(detail.actualPayDate, 'YYYY-MM-DD') || '-' }}
        </el-descriptions-item>
        <el-descriptions-item label="计税规则">
          <dict-tag
            v-if="detail.taxRule !== undefined && detail.taxRule !== null"
            :type="DICT_TYPE.BUS_BILL_TAX_RULE"
            :value="detail.taxRule"
          />
          <span v-else>-</span>
        </el-descriptions-item>
        <el-descriptions-item label="税率(%)">
          {{ detail.taxRate ?? '-' }}
        </el-descriptions-item>
        <el-descriptions-item label="备注" :span="2">
          {{ detail.remark || '-' }}
        </el-descriptions-item>
      </el-descriptions>
    </div>
    <template #footer>
      <el-button type="primary" plain @click="dialogVisible = false">关 闭</el-button>
    </template>
  </Dialog>
</template>
<script lang="ts" setup>
import { DICT_TYPE } from '@/utils/dict'
import { formatDate } from '@/utils/formatTime'
import * as BillApi from '@/api/bus/bill'

defineOptions({ name: 'BusBillDetail' })

const dialogVisible = ref(false) // 弹窗的是否展示
const detailLoading = ref(false) // 详情的加载中
const detail = ref<BillApi.BillVO>({}) // 详情数据

/** 打开弹窗，加载账单详情 */
const open = async (id: number) => {
  dialogVisible.value = true
  detailLoading.value = true
  try {
    detail.value = await BillApi.getBill(id)
  } finally {
    detailLoading.value = false
  }
}
defineExpose({ open }) // 提供 open 方法，用于打开弹窗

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
.bill-detail {
  min-height: 120px;
}

/* 顶部概要区 */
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

/* 金额概要卡片 */
.amount-cards {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 12px;
  margin-bottom: 20px;
}

.amount-card {
  padding: 14px 16px;
  background: var(--el-fill-color-lighter);
  border: 1px solid var(--el-border-color-lighter);
  border-radius: 4px;

  &__label {
    margin-bottom: 8px;
    font-size: 12px;
    color: var(--el-text-color-secondary);
  }

  &__value {
    font-size: 20px;
    font-weight: 600;
    font-variant-numeric: tabular-nums;
    color: var(--el-text-color-primary);
  }

  /* 主金额使用主题色强调 */
  &--primary {
    background: var(--el-color-primary-light-9);
    border-color: var(--el-color-primary-light-7);

    .amount-card__value {
      color: var(--el-color-primary);
    }
  }
}
</style>
