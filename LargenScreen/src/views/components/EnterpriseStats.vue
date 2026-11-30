<template>
  <BasePanel title="入驻企业" subtitle="ENTERPRISE">
    <div class="enterprise">
      <div class="stat-grid">
        <div v-for="item in enterpriseStats" :key="item.label" class="stat-item">
          <span class="stat-label">{{ item.label }}</span>
          <div class="stat-value">
            <CountUp class="num" :value="item.value" />
            <em>{{ item.unit }}</em>
          </div>
        </div>
      </div>

      <div class="company-box">
        <p class="company-title">代表企业</p>
        <ul class="company-list">
          <li v-for="name in companies" :key="name">
            <i></i>
            <span>{{ name }}</span>
          </li>
        </ul>
      </div>
    </div>
  </BasePanel>
</template>

<script setup>
import BasePanel from '@/components/BasePanel.vue'
import CountUp from '@/components/CountUp.vue'
import { companies, enterpriseStats } from '@/config/parkData'
</script>

<style scoped>
.enterprise {
  display: flex;
  flex-direction: column;
  height: 100%;
}

.stat-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  gap: 10px;
}

.stat-item {
  padding: 8px 12px;
  border-radius: 10px;
  background: linear-gradient(120deg, rgba(150, 215, 255, 0.12), rgba(40, 140, 210, 0.03));
  border: 1px solid rgba(120, 200, 245, 0.16);
  transition: background 0.3s, border-color 0.3s, transform 0.3s;
}

.stat-item:hover {
  transform: translateY(-2px);
  background: linear-gradient(120deg, rgba(150, 225, 255, 0.2), rgba(40, 150, 220, 0.06));
  border-color: rgba(150, 225, 255, 0.4);
}

.stat-label {
  font-size: calc(12px * var(--fs));
  color: #9fc2da;
}

.stat-value {
  display: flex;
  align-items: baseline;
  gap: 4px;
  margin-top: 3px;
}

.stat-value .num {
  font-size: calc(24px * var(--fs));
  line-height: 1;
}

.stat-value em {
  font-style: normal;
  font-size: calc(11px * var(--fs));
  color: #8fb8d8;
}

.company-box {
  display: flex;
  flex-direction: column;
  gap: 9px;
  margin-top: auto;
  padding-top: 12px;
  border-top: 1px dashed rgba(70, 170, 235, 0.22);
}

.company-title {
  font-size: calc(12px * var(--fs));
  letter-spacing: 1px;
  color: var(--cyan);
}

.company-list {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
}

.company-list li {
  display: flex;
  align-items: center;
  gap: 6px;
  width: calc(25% - 6px);
  font-size: calc(12px * var(--fs));
  color: #c7e2f3;
}

.company-list i {
  width: 5px;
  height: 5px;
  flex-shrink: 0;
  border-radius: 50%;
  background: var(--cyan);
  box-shadow: 0 0 6px rgba(75, 225, 255, 0.8);
}
</style>
