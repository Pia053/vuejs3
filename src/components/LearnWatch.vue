<script setup>
import { ref, watch } from "vue";

const count = ref(0);
const textDOM = ref(null); // Biến để tham chiếu tới thẻ <p>

// --- TRƯỜNG HỢP 1: MẶC ĐỊNH (flush: 'pre') ---
watch(count, () => {
  // 1. Dữ liệu trong code (Đã mới)
  console.log("--- WATCH CHẠY ---");
  console.log("1. Giá trị biến count:", count.value);

  // 2. Dữ liệu trên màn hình (Vẫn cũ!)
  // Lấy text thật sự đang hiện trên HTML
  const domValue = document.getElementById("my-number").innerText;
  console.log("2. Giá trị trên màn hình (DOM):", domValue);

  if (count.value != domValue) {
    console.log("=> KẾT LUẬN: Màn hình CHƯA kịp cập nhật!");
  }
});

const increment = () => count.value++;
</script>

<template>
  <div class="box">
    <h3>Thí nghiệm thời gian</h3>
    <p>
      Số trên tường: <strong id="my-number">{{ count }}</strong>
    </p>
    <button @click="increment">Tăng số (+)</button>
  </div>
</template>

<style scoped>
.box {
  border: 2px solid red;
  padding: 20px;
}
</style>
