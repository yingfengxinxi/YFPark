<template>
  <BasePanel title="园区概况" subtitle="PARK OVERVIEW">
    <div class="overview">
      <p class="intro">{{ parkBase.intro }}</p>

      <div class="info-list">
        <div v-for="item in overviewItems" :key="item.label" class="info-item">
          <span class="tag">{{ item.label }}</span>
          <span class="val">{{ item.value }}</span>
        </div>
      </div>

      <div class="honor-row">
        <span v-for="honor in honors" :key="honor" class="honor">{{ honor }}</span>
      </div>
    </div>
  </BasePanel>
</template>

<script setup>
import BasePanel from '@/components/BasePanel.vue'
import { honors, overviewItems, parkBase } from '@/config/parkData'
</script>

<style scoped>
.overview {
  display: flex;
  flex-direction: column;
  height: 100%;
}

.intro {
  display: -webkit-box;
  overflow: hidden;
  flex-shrink: 0;
  -webkit-line-clamp: 4;
  -webkit-box-orient: vertical;
  font-size: calc(12px * var(--fs));
  line-height: 1.55;
  color: #a7c8de;
  text-align: justify;
}

.info-list {
  display: flex;
  flex-direction: column;
  gap: 6px;
  margin-top: 10px;
}

.info-item {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 0 6px;
  border-radius: 8px;
  font-size: calc(13px * var(--fs));
  transition: background 0.3s;
}

.info-item:hover {
  background: rgba(150, 215, 255, 0.08);
}

.tag {
  flex-shrink: 0;
  padding: 2px 8px;
  font-size: calc(12px * var(--fs));
  color: var(--cyan);
  background: rgba(75, 225, 255, 0.1);
  border: 1px solid rgba(75, 225, 255, 0.22);
  border-radius: 6px;
}

.val {
  overflow: hidden;
  color: #cfe7f7;
  white-space: nowrap;
  text-overflow: ellipsis;
}

.honor-row {
  display: flex;
  flex-wrap: wrap;
  gap: 5px;
  margin-top: auto;
  padding-top: 6px;
}

.honor {
  padding: 2px 9px;
  font-size: calc(11px * var(--fs));
  color: #8fd8b6;
  background: rgba(60, 200, 140, 0.1);
  border: 1px solid rgba(90, 220, 160, 0.28);
  border-radius: 999px;
}
</style>
