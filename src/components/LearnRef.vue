<template>
  <div class="box">
    <h3>Bài 1: Học về Ref</h3>
    <p>Số đếm: {{ count }}</p>
    <p>Thông điệp: {{ message }}</p>

    <button @click="updateData">Click thay đổi Ref</button>
  </div>
</template>

<script setup>
import { ref } from "vue";

// 1. Khởi tạo: Vue bọc số 0 vào trong một object: {value: 0}
const count = ref(0);
const message = ref("Hello intern");

const updateData = () => {
  // 2.Trong script: Bắt buộc sử dụng .value
  // Vì ra đang nói chuyện với "Hộp", ta phải mở cái họp đó ra để lấy lõi
  count.value += 1;
  message.value = "Đã click lúc " + new Date().toLocaleTimeString();

  console.log("Count object:", count);
  console.log("Count value:", count.value);
};
</script>

<style>
.box {
  border: 1px dashed red;
  padding: 10px;
  margin-bottom: 20px;
}
</style>
