<template>
  <BasePanel title="园区功能" subtitle="PARK FUNCTION">
    <ul class="function-list">
      <li v-for="item in functions" :key="item.name" class="function-item">
        <span class="fn-icon">{{ item.icon }}</span>
        <div class="fn-text">
          <span class="fn-name">{{ item.name }}</span>
          <span class="fn-desc">{{ item.desc }}</span>
        </div>
      </li>
    </ul>
  </BasePanel>
</template>

<script setup>
import BasePanel from '@/components/BasePanel.vue'
import { functions } from '@/config/parkData'
</script>

<style scoped>
.function-list {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  align-content: center;
  gap: 9px 12px;
  height: 100%;
}

.function-item {
  display: flex;
  align-items: center;
  gap: 9px;
  min-width: 0;
  padding: 5px 9px;
  border-radius: 10px;
  background: linear-gradient(120deg, rgba(150, 215, 255, 0.12), rgba(40, 140, 210, 0.03));
  border: 1px solid rgba(120, 200, 245, 0.14);
  transition: all 0.3s cubic-bezier(0.22, 0.68, 0.3, 1);
}

.function-item:hover {
  background: linear-gradient(120deg, rgba(150, 225, 255, 0.2), rgba(40, 150, 220, 0.06));
  border-color: rgba(150, 225, 255, 0.42);
  box-shadow: 0 0 16px rgba(75, 225, 255, 0.14);
  transform: translateY(-2px);
}

.fn-icon {
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  width: 28px;
  height: 28px;
  font-family: var(--font-title);
  font-size: calc(15px * var(--fs));
  color: #9becff;
  background: radial-gradient(circle at 50% 50%, rgba(75, 225, 255, 0.22), rgba(47, 143, 255, 0.06));
  border: 1px solid rgba(75, 225, 255, 0.42);
  border-radius: 50%;
}

.fn-text {
  display: flex;
  flex-direction: column;
  gap: 2px;
  min-width: 0;
}

.fn-name {
  font-size: calc(13px * var(--fs));
  color: #dcefff;
}

.fn-desc {
  overflow: hidden;
  /* 固定字号：描述为单行省略，放大字号会被截断 */
  font-size: 10px;
  color: #8fb8d8;
  white-space: nowrap;
  text-overflow: ellipsis;
}
</style>
