<script setup>
const emit = defineEmits(["buy-product", "delete-product"]);

const props = defineProps({
  title: String,
  price: {
    type: Number,
    required: true, // Bắt buộc phải truyền
    default: 0, // giá trị mặc định nếu Cha quên truyền
  },
  isSale: Boolean, // Không bắt buộc, mặc định là false
});

const handleBuy = () => {
  emit("buy-product", 100);
};

console.log(props.title);
</script>

<template>
  <div class="card">
    <h3>{{ title }}</h3>
    <p>Giá: {{ price }}k</p>
    <span v-if="isSale">🔥 Đang giảm giá!</span>
    <button @click="handleBuy">Mua Ngay</button>
    <button @click="$emit('delete-product')">Xóa</button>
  </div>
</template>
