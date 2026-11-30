<template>
  <!-- 客户详情 -->
  <el-dialog v-model="dialogVisible" title="客户详情" width="720px" :close-on-click-modal="false">
    <el-descriptions :column="2" border v-loading="detailLoading">
      <el-descriptions-item label="企业名称">{{ detail.name }}</el-descriptions-item>
      <el-descriptions-item label="企业简称">{{ detail.shortName || '--' }}</el-descriptions-item>
      <el-descriptions-item label="所属园区">{{ detail.villageName || '--' }}</el-descriptions-item>
      <el-descriptions-item label="信用代码">{{ detail.creditCode || '--' }}</el-descriptions-item>
      <el-descriptions-item label="法人">{{ detail.legalPerson || '--' }}</el-descriptions-item>
      <el-descriptions-item label="主联系人">{{ detail.contactPerson || '--' }}</el-descriptions-item>
      <el-descriptions-item label="联系人电话">{{ detail.contactMobile || '--' }}</el-descriptions-item>
      <el-descriptions-item label="企业邮箱">{{ detail.email || '--' }}</el-descriptions-item>
      <el-descriptions-item label="状态">
        <el-tag :type="detail.status === 0 ? 'success' : 'danger'">
          {{ detail.status === 0 ? '启用' : '禁用' }}
        </el-tag>
      </el-descriptions-item>
      <el-descriptions-item label="创建时间">
        {{ formatDate(detail.createTime) }}
      </el-descriptions-item>
      <el-descriptions-item label="联系地址" :span="2">{{ detail.address || '--' }}</el-descriptions-item>
      <el-descriptions-item label="备注" :span="2">{{ detail.remark || '--' }}</el-descriptions-item>
    </el-descriptions>
    <template #footer>
      <el-button @click="dialogVisible = false">关闭</el-button>
    </template>
  </el-dialog>
</template>

<script setup lang="ts">
import { formatDate } from '@/utils/formatTime'
import { CustomerApi, CustomerVO } from '@/api/bus/customer'

defineOptions({ name: 'CustomerDetail' })

const dialogVisible = ref(false)
const detailLoading = ref(false)
const detail = ref<CustomerVO>({})

/** 打开弹窗 */
const open = async (id: number) => {
  dialogVisible.value = true
  detail.value = {}
  detailLoading.value = true
  try {
    detail.value = await CustomerApi.getCustomer(id)
  } finally {
    detailLoading.value = false
  }
}
defineExpose({ open })
</script>
