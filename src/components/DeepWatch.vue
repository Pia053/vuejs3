<template>
  <div class="box">
    <h3>Deep Dive Watchers</h3>

    <div class="control-panel">
      <div class="card">
        <p>Âm lượng: {{ volume }}</p>
        <button @click="changeVolume">Tăng Volume (+10)</button>
      </div>

      <div class="card">
        <p>Theme: {{ settings.theme }}</p>
        <button @click="toggleTheme">Đổi Theme</button>
      </div>

      <!-- <div class="card">
        <p>User Level: {{ userProfile.stats.level }}</p>
        <button @click="levelUp">Luyện cấp (Dừng ở Lv 3)</button>
      </div> -->
    </div>

    <div class="log-area">
      <h4>Logs hoạt động:</h4>
      <ul>
        <li v-for="(log, i) in logs" :key="i">{{ log }}</li>
      </ul>
    </div>
  </div>

  <p>
    E nghĩ là immediate là watch chỉ chạy khi load trang và nó vẫn chạy callback
    khi mà mục tiêu thay đổi giá trị
  </p>
</template>

<script setup>
import { ref, reactive, watch } from "vue";

const volume = ref(0);
const settings = reactive({
  theme: "dark",
  notifications: {
    email: true,
    sms: false,
  },
});
const logs = ref([]);

const addLog = (msg) =>
  logs.value.unshift(`${new Date().toLocaleTimeString()} - ${msg}`);

// ==========================================
// 1. WATCH REF & IMMEDIATE (Chạy khi Mount)
// ==========================================
watch(
  volume,
  (newVal, oldVal) => {
    if (newVal > 50) {
      addLog(`🔊 Âm lượng lớn: ${newVal}% (Trước đó: ${oldVal}%)`);
    }
  },
  { immediate: true } // <--- Chạy ngay lập tức với giá trị 0 khi load trang
);

// ==========================================
// 2. WATCH REACTIVE (VẤN ĐỀ REFERENCE)
// ======================================
watch(
  () => settings.theme,
  (newTheme, oldTheme) => {
    addLog(`🎨 Đổi giao diện: ${oldTheme} -> ${newTheme}`);
  },
  { immediate: true }
);

// Các hàm thay đổi dữ liệu để test
const changeVolume = () => (volume.value += 10);
const toggleTheme = () =>
  (settings.theme = settings.theme === "dark" ? "light" : "dark");
</script>

<style scoped>
.box {
  padding: 20px;
  font-family: monospace;
}
.control-panel {
  display: flex;
  gap: 20px;
  margin-bottom: 20px;
}
.card {
  border: 1px solid #ccc;
  padding: 15px;
  border-radius: 8px;
  flex: 1;
}
.log-area {
  background: #f4f4f4;
  padding: 15px;
  border-radius: 8px;
  height: 200px;
  overflow-y: auto;
}
button {
  cursor: pointer;
  padding: 5px 10px;
  margin-top: 10px;
}
</style>
