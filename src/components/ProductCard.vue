<script setup>
defineProps({
  id: Number,
  name: String,
  price: Number,
});

const emit = defineEmits(["add-to-cart"]);
</script>

<template>
  <div>
    <h3>{{ name }}</h3>
    <p>Giá: {{ price }}k</p>
    <button @click="emit('add-to-cart', id)">Thêm vào giỏ hàng</button>
  </div>
</template>
