<template>
  <BasePanel title="园区动态" subtitle="PARK NEWS">
    <div class="news-viewport">
      <ul class="news-track">
        <!-- 复制一份列表，滚动到一半时无缝衔接 -->
        <li v-for="(item, i) in loopList" :key="i" class="news-item">
          <span class="date">{{ item.date }}</span>
          <span class="tag">{{ item.tag }}</span>
          <span class="title">{{ item.title }}</span>
        </li>
      </ul>
    </div>
  </BasePanel>
</template>

<script setup>
import { computed } from 'vue'
import BasePanel from '@/components/BasePanel.vue'
import { newsList } from '@/config/parkData'

const loopList = computed(() => [...newsList, ...newsList])
</script>

<style scoped>
.news-viewport {
  height: 100%;
  overflow: hidden;
}

.news-track {
  display: flex;
  flex-direction: column;
  animation: newsScroll 26s linear infinite;
}

/* 悬停时暂停滚动，方便阅读 */
.news-viewport:hover .news-track {
  animation-play-state: paused;
}

.news-item {
  display: flex;
  align-items: center;
  flex-shrink: 0;
  gap: 8px;
  height: 34px;
  padding: 0 4px;
  border-radius: 8px;
  border-bottom: 1px dashed rgba(130, 200, 245, 0.14);
  cursor: pointer;
  transition: background 0.3s, transform 0.3s cubic-bezier(0.22, 0.68, 0.3, 1);
}

.news-item:hover {
  background: linear-gradient(90deg, rgba(150, 225, 255, 0.14), transparent);
  transform: translateX(4px);
}

.date {
  flex-shrink: 0;
  font-family: var(--font-number);
  /* 固定字号：与标题宽度绑定，放大后标题会被截断 */
  font-size: 15px;
  color: var(--cyan);
}

.tag {
  flex-shrink: 0;
  padding: 2px 8px;
  font-size: 11px;
  color: #8fd8b6;
  background: rgba(60, 200, 140, 0.1);
  border: 1px solid rgba(90, 220, 160, 0.28);
  border-radius: 999px;
}

.title {
  overflow: hidden;
  /* 固定字号：新闻标题为单行省略，放大字号会被截断 */
  font-size: 13px;
  color: #c7e2f3;
  white-space: nowrap;
  text-overflow: ellipsis;
}

/* 循环滚动：位移到一半正好接上副本 */
@keyframes newsScroll {
  0% {
    transform: translateY(0);
  }
  100% {
    transform: translateY(-50%);
  }
}
</style>
