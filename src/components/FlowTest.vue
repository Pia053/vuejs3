<template>
  <div style="border: 2px solid green; padding: 20px">
    <h2>Test Flow</h2>
    <p>Số: {{ count }}</p>
    <p>Gấp đôi: {{ double }}</p>
    <button @click="increment">Tăng số</button>

    <h3>Lưu ý luồng chạy</h3>
    <p>
      <ol>
            <li>count.value tăng</li>
            <li>
                  Dependency System báo: "Ai phụ tuộc cao giơ tay"
                  <ul>
                        <li>
                              Computed (double) giơ tay nhưng đánh dấu là dirty = true bẩn, chưa tính lại
                        </li>
                        <li>
                              Watch giơ tay
                        </li>
                         <li>
                              Template function giơ tay
                        </li>
                  </ul>
            </li>
            <li>
                  Vue xử lý
                  <ul>
                        <li>
                              watch callback dduwcoj gọi Flush: Pre mặc định -> log watch xuất hiện
                        </li>
                        <li>
                              watch chạy xong, đến lượt render template
                        </li>                        <li>
                              Template vẽ lại, gặp biến double
                        </li>
                         <li>
                              Template hỏi biến double: " Mày có giá trị mới chưa"
                        </li>
                          <li>
                             double bảo "Tao bị đánh dấu là dirty rồi, đợi tao tính lại" -> log computed xuất hiện
                        </li>
                        <li>
                              double trả về giá trị mới. Template hiện lên
                        </li>
                  </ul>
            </li>
      </ol>
    </p>
  </div>
</template>

<script setup>
import { ref, computed, watch, onUpdated, onBeforeUpdate } from "vue";

console.log("1. [SETUP] Bắt đầu chạy script");

const count = ref(1);

const double = computed(() => {
  console.log("4. [COMPUTED] Đang tính toán lại double...");
  return count.value * 2;
});

// Watch
watch(count, (newVal) => {
  console.log("3. [WATCH] Phát hiện count đổi sang:", newVal);
});

// Method
const increment = () => {
  console.log("2. [EVENT] Bắt đầu click nút tăng");
  count.value++;
  console.log("   [EVENT] Đã set value xong (nhưng DOM chưa đổi)");
};

onBeforeUpdate(() => console.log("5. [HOOK] Chuẩn bị update DOM"));
onUpdated(() => console.log("6. [HOOK] Đã update DOM xong"));

console.log("   [SETUP] Kết thúc script");
</script>
