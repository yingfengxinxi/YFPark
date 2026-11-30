<template>
  <!-- 中部配套服务条 -->
  <section class="service-bar">
    <div class="bar-title">
      <h3>配套服务</h3>
      <p>SUPPORTING SERVICE</p>
    </div>
    <ul class="service-list">
      <li v-for="item in services" :key="item.name" class="service-item">
        <span class="icon">{{ item.icon }}</span>
        <div class="text">
          <span class="name">{{ item.name }}</span>
          <span class="desc">{{ item.desc }}</span>
        </div>
      </li>
    </ul>
  </section>
</template>

<script setup>
import { services } from '@/config/parkData'
</script>

<style scoped>
.service-bar {
  position: relative;
  display: flex;
  align-items: center;
  flex-shrink: 0;
  height: 124px;
  padding: 0 20px;
  overflow: hidden;
  background: var(--panel-bg);
  border: 1px solid rgba(140, 205, 245, 0.2);
  border-radius: 16px;
  box-shadow: inset 0 1px 0 rgba(200, 240, 255, 0.2), 0 10px 30px rgba(0, 0, 0, 0.3);
  -webkit-backdrop-filter: blur(7px) saturate(150%);
  backdrop-filter: blur(7px) saturate(150%);
}

/* 顶部长光线 + 底部渐隐，呼应数据面板 */
.service-bar::before {
  content: '';
  position: absolute;
  top: -1px;
  right: 0;
  left: 0;
  height: 1px;
  background: linear-gradient(90deg, transparent, rgba(75, 225, 255, 0.65), transparent);
}

.service-bar::after {
  content: '';
  position: absolute;
  right: 0;
  bottom: -1px;
  left: 0;
  height: 1px;
  background: linear-gradient(90deg, rgba(75, 225, 255, 0.5), transparent 60%);
}

.service-item:hover .icon {
  color: #ffffff;
  border-color: rgba(140, 235, 255, 0.85);
  box-shadow: inset 0 0 12px rgba(75, 225, 255, 0.35), 0 0 12px rgba(75, 225, 255, 0.35);
}

.bar-title {
  display: flex;
  flex-direction: column;
  justify-content: center;
  flex-shrink: 0;
  width: 148px;
  height: 76px;
  padding-left: 14px;
  border-radius: 10px;
  background: linear-gradient(90deg, rgba(75, 225, 255, 0.14), rgba(75, 225, 255, 0.02));
  box-shadow: inset 3px 0 0 var(--cyan);
}

.bar-title h3 {
  font-family: var(--font-title);
  font-size: calc(21px * var(--fs));
  font-weight: normal;
  letter-spacing: 3px;
  color: #e8f7ff;
  text-shadow: 0 0 12px rgba(75, 225, 255, 0.55);
}

.bar-title p {
  margin-top: 4px;
  font-size: calc(10px * var(--fs));
  letter-spacing: 1px;
  color: rgba(143, 200, 240, 0.7);
}

.service-list {
  display: grid;
  flex: 1;
  grid-template-columns: repeat(3, 1fr);
  align-content: center;
  gap: 6px 10px;
  min-width: 0;
  padding-left: 18px;
}

.service-item {
  display: flex;
  align-items: center;
  gap: 9px;
  min-width: 0;
  padding: 6px 10px;
  border-radius: 10px;
  background: linear-gradient(135deg, rgba(150, 215, 255, 0.12), rgba(20, 82, 130, 0.03));
  border: 1px solid rgba(120, 200, 245, 0.16);
  transition: all 0.3s cubic-bezier(0.22, 0.68, 0.3, 1);
}

.service-item:hover {
  background: linear-gradient(135deg, rgba(150, 225, 255, 0.2), rgba(30, 120, 180, 0.08));
  border-color: rgba(150, 225, 255, 0.45);
  box-shadow: 0 6px 18px rgba(0, 0, 0, 0.24), 0 0 16px rgba(75, 225, 255, 0.12);
  transform: translateY(-3px);
}

.icon {
  display: flex;
  align-items: center;
  justify-content: center;
  flex-shrink: 0;
  width: 30px;
  height: 30px;
  font-family: var(--font-title);
  font-size: calc(16px * var(--fs));
  color: #9becff;
  background: radial-gradient(circle at 50% 50%, rgba(75, 225, 255, 0.2), rgba(47, 143, 255, 0.06));
  border: 1px solid rgba(75, 225, 255, 0.45);
  border-radius: 50%;
  box-shadow: inset 0 0 10px rgba(75, 225, 255, 0.2);
}

.text {
  display: flex;
  flex-direction: column;
  gap: 3px;
  min-width: 0;
}

.name {
  overflow: hidden;
  font-size: calc(13px * var(--fs));
  color: #dcefff;
  white-space: nowrap;
  text-overflow: ellipsis;
}

.desc {
  overflow: hidden;
  font-size: calc(11px * var(--fs));
  color: #8fb8d8;
  white-space: nowrap;
  text-overflow: ellipsis;
}
</style>
