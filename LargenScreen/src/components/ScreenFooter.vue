<template>
  <!-- 底部信息栏：园区地址、口号、数据说明 -->
  <footer class="screen-footer">
    <div class="footer-item">
      <span class="label">园区地址</span>
      <span>{{ parkBase.address }}</span>
    </div>
    <div class="footer-slogan">
      <i></i>
      <span>数字赋能产业 · 创新驱动未来</span>
      <i></i>
    </div>
    <div class="footer-item align-right">
      <span class="label">数据说明</span>
      <span>静态演示数据</span>
    </div>
  </footer>
</template>

<script setup>
import { parkBase } from '@/config/parkData'
</script>

<style scoped>
.screen-footer {
  position: absolute;
  right: 0;
  bottom: 0;
  left: 0;
  z-index: 20;
  display: flex;
  align-items: center;
  height: var(--footer-h);
  padding: 0 34px;
  background: url('@/assets/images/bottomTitleBg.png') center bottom / 100% 100% no-repeat;
}

.footer-item {
  display: flex;
  align-items: center;
  flex: 1;
  gap: 10px;
  font-size: calc(13px * var(--fs));
  color: #a9c9e0;
  text-shadow: 0 1px 6px rgba(1, 10, 18, 0.95), 0 0 12px rgba(1, 10, 18, 0.85);
}

.footer-item .label {
  padding: 3px 10px;
  font-size: calc(12px * var(--fs));
  color: var(--cyan);
  background: rgba(75, 225, 255, 0.1);
  border: 1px solid rgba(75, 225, 255, 0.35);
  border-radius: 999px;
}

.align-right {
  justify-content: flex-end;
}

.footer-slogan {
  display: flex;
  align-items: center;
  flex: 0 0 auto;
  gap: 14px;
  font-family: var(--font-title);
  font-size: calc(20px * var(--fs));
  letter-spacing: 4px;
  color: #d9f3ff;
  text-shadow: 0 0 14px rgba(75, 225, 255, 0.5);
}

.footer-slogan i {
  width: 76px;
  height: 1px;
  background: linear-gradient(90deg, transparent, rgba(75, 225, 255, 0.9));
}

.footer-slogan i:last-child {
  background: linear-gradient(90deg, rgba(75, 225, 255, 0.9), transparent);
}
</style>
