<template>
  <div>
    <h1>Số hiện tại: {{ count }}</h1>
    <button @click="runBatching">Chạy Test Batching</button>
  </div>
</template>

<script setup>
import { ref, onUpdated } from "vue";
const count = ref(0);

// Hàm này chạy mỗi khi DOM thực sự được vẽ lại
onUpdated(() => {
  console.log("🎨 DOM đã được vẽ lại! (Sơn tường xong)");
});

const runBatching = () => {
  console.log("---- Bắt đầu hàm ----");

  for (let i = 1; i <= 100; i++) {
    count.value = i;
    console.log(`Đã gán count = ${i}`);
  }

  console.log("--- Kết thúc hàm ---");
};
</script>
