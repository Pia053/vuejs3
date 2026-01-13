<script setup>
const tabs = [
  {
    id: 1,
    title: "Thông tin",
    content: "Nội dung thông tin sản phẩm",
  },
  { id: 2, title: "Đánh giá", content: "Sản phẩm 5 sao! Tuyệt vời." },
  { id: 3, title: "Cài đặt", content: "Cấu hình hệ thống tại đây." },
];

const currentTabId = ref(1);
</script>
<template>
  <div class="tabs-container">
    <div class="tabs-header">
      <button
        v-for="tab in tabs"
        :key="tab.id"
        class="tab-btn"
        :class="{ active: currentTabId == tab.id }"
        @click="currentTabId = tab.id"
      >
        {{ tab.title }}
      </button>

      <div class="tabs-body">
        <div
          v-for="tab in tabs"
          :key="tab.id"
          v-show="currentTabId === tab.id"
          class="tab-content"
        >
          <h3>{{ tab.title }}</h3>
          <p>{{ tab.content }}</p>
        </div>
      </div>
    </div>
  </div>
</template>
<style scoped>
.tabs-header {
  display: flex;
  gap: 10px;
  border-bottom: 1px solid #ccc;
  padding-bottom: 10px;
}
.tab-btn {
  padding: 8px 16px;
  border: none;
  background: #f0f0f0;
  cursor: pointer;
  border-radius: 4px;
}
.tab-btn.active {
  background: #42b983;
  color: white;
  font-weight: bold;
}
.tabs-body {
  padding: 20px;
  border: 1px solid #eee;
  margin-top: 10px;
}
</style>
