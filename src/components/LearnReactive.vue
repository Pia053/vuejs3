<template>
  <div class="box">
    <h3>Bài 2: Học về Reactive</h3>
    <p>Tên: {{ profile.name }}</p>
    <p>Level: {{ profile.stats?.level }} (Exp: {{ profile.stats.exp }})</p>
    <ul>
      <li v-for="hobby in profile.hobbies" :key="hobby">{{ hobby }}</li>
    </ul>

    <button @click="trainLevel">Luyện cấp (Reactive)</button>

    <h3>Chú Ý: Destructuring phá vỡ cấu trúc - Gán đề object</h3>
  </div>
</template>

<script setup>
import { reactive, toRefs } from "vue";
// 1. Khỏi tạo
const profile = reactive({
  name: "Nguyễn văn A",
  stats: {
    level: 1,
    exp: 0,
  },
  hobbies: ["Code", "Cofee"],
});

let user = reactive({
  name: "Tèo",
  age: 18,
});

// ❌ SAI: Lúc này 'myName' chỉ là string 'Tèo' bình thường, không còn liên kết với Vue nữa
let { name: myName } = user;
// ✅ ĐÚNG: Phải dùng toRefs để giữ kết nối
let { name: myNameLinked } = toRefs(user);

// ❌ SAI: Gán đè thế này sẽ làm mất tính năng Proxy.
// Biến user bây giờ là object thường, Vue không theo dõi nữa.
user = { name: "B" };

// ✅ ĐÚNG: Chỉ sửa thuộc tính bên trong
Object.assign(user, { name: "B" });
// HOẶC: user.name = 'B'

const trainLevel = () => {
  profile.stats.level++;
  profile.stats.exp += 100;
  profile.hobbies.push("Sleep");
};
</script>

<style scoped>
.box {
  border: 1px dashed blue;
  padding: 10px;
}
</style>
