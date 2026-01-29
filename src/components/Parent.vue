<script setup>
import { ref } from "vue";
import ChildComponent from "./Child.vue";
import ProductCard from "./ProductCard.vue";

const productName = ref("Iphone 15");
const total = ref(0);
const cartCount = ref(0);
const products = ref([
  { id: 1, name: "Áo", price: 100 },
  { id: 2, name: "Quần", price: 200 },
  { id: 3, name: "Giày", price: 300 },
]);

// Hàm này chạy khi con bắn sự kiện 'buy-product'
const onUserBuy = (quantity) => {
  console.log("Con nó báo khách mua số lượng:", quantity);
  total.value += quantity;
};

const handleAddToCart = (id) => {
  cartCount.value++;
  console.log("Thêm sản phẩm vào giỏ hàng", id);
};
</script>

<template>
  <div>
    <h1>Parent Component {{ total }}</h1>
    <ChildComponent
      @buy-product="onUserBuy"
      title="Áo"
      :price="100"
      :isSale="true"
    />
    <ChildComponent
      @buy-product="onUserBuy"
      :title="productName"
      :price="30000"
      :is-sale="true"
    />
  </div>

  <div>
    <h1>Bài tập</h1>
    <h2>Giỏ hàng {{ cartCount }}</h2>
    <ProductCard
      v-for="product in products"
      :key="product.id"
      :id="product.id"
      :name="product.name"
      :price="product.price"
      @add-to-cart="handleAddToCart"
    />
  </div>
</template>
