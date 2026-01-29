<template>
  <CustomCounter
    v-model="count"
    v-model:age="age"
    v-model:name="name"
    :address="address"
    @update:address="handleUpdateAddress"
    :wallet="wallet"
  />
  <p>
    Giá trị ở Cha: {{ count }} - Tên: {{ name }} - Tuổi: {{ age }} - Địa chỉ:
    {{ address }}
  </p>

  <div style="margin-top: 20px">
    <BaseInput label="Tên" v-model="email" />
  </div>
</template>

<script setup>
import { ref } from "vue";
import CustomCounter from "./CustomCounter.vue";
import BaseInput from "./BaseInput.vue";

const count = ref(0);
const age = ref(20);
const name = ref("Tuan");
const address = ref("Hanoi");
const wallet = ref(1000);
const email = ref("");

const handleUpdateAddress = (value) => {
  address.value = value + "123";
};
</script>

<!-- 
v-model là viết tắt cửa  :value + @update:modelValue
Để mặc định điều này view giao kèo:
Props: modelValue
Emit: update:modelValue

Tổng kết lại
v-model dùng ở input: @input + :value
v-model dùng ở component: @update:modelValue + :modelValue
:value và @update:modelValue có thể bóc tách để xử lý riêng = v-model
 -->
