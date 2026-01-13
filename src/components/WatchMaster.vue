<script setup>
import { reactive, ref, watch } from "vue";

const message = ref("");
const formData = reactive({
  name: "",
  score: 0,
});
const list = ref([]);
const number = ref(0);

// Level 1
watch(message, (newVal) => console.log(`Bạn vừa nhập: ${newVal}`));

// Level 2
watch(
  () => formData.score,
  (newVal, oldVal) => {
    if (newVal < 0) {
      formData.score = 0;
    }
  }
);

const handlePush = () => {
  list.value.push(number.value);
};

// Level 3
watch(
  list,
  (newVal, oldVal) => {
    list.value.length > 0
      ? list.value.map((num) => {
          console.log(`Danh sách hiện có của phần tử ${num}`);
        })
      : console.log("Không có dữ liệu");
  },
  {
    immediate: true,
    deep: true,
  }
);
</script>

<template>
  <input v-model="message" />

  <input placeholder="Nhập Tên" v-model="formData.name" />
  <input placeholder="Nhập điểm" v-model="formData.score" />
  <br />
  <input placeholder="Nhập số" v-model="number" />
  <button @click="handlePush">Thêm vào danh sách</button>
</template>
