<template>
  <div class="computed-box">
    <h3>Bài 3: Học về Computed</h3>
    <h4>1. The why</h4>
    <p>
      Nếu viết logic nối chuỗi trong HTML firstName + "" + lastName rất rối. Nếu
      tạo hàm getFullName thì mỗi lần web render lại -> <b>Tốn tài nguyên</b>
      <br />
      <h4>Computed sinh ra để giải quyết 2 việc:</h4>
      <ul>
            <li>làm code HTML gọn gàng</li>
            <li>Tối ưu nhờ cache (Bộ nhớ đệm)</li>
      </ul>
    </p>
    <br>


    <h4>2. Cách hoạt động</h4>
    <p>Theo dõi hoạt động dựa trên cơ chế Dependency Tracking (Theo dõi sự phụ thuộc)</p>
    <ul>
          <li>Khi khai báo computed A = B + 1</li>
          <li>Vue ghi nhớ "A phụ thuộc vào B"</li>
          <li><b>Lần đầu chạy: </b> Tính toán ra kết quả lưu vào cache</li>
          <li><b>Lần sau chạy: </b> Nếu B không đổi, Vue trả về kết quả trong cache. Nếu B đổi thì nó mưới tính toán được</li>
      </ul>

      <h4>3. Bài Tập</h4>
    <div class="row">
      <label>Giá bán: </label>
      <input type="number" v-model="price" />
    </div>

    <div class="row">
      <label>Số lượng:</label>
      <button @click="quantity--">-</button>
      <strong> {{ quantity }} </strong>
      <button @click="increment">+</button>
    </div>

    <hr />
    <p>
      Tổng tiền (Computed): <strong>{{ total }} </strong>
    </p>
    <p>Mã giảm giá: <input v-model="discountCode" /></p>
    <p style="color: red">Thanh Toán: {{ finalPrice }}</p>
    <p>Ghi chú: {{ message }}</p>

    <h3>Nâng cao: Writable Computed</h3>

    <p>Họ: <strong>{{ firstName }}</strong></p>
    <p>Tên: <strong>{{ lastName }}</strong></p>

    <div style="margin-top: 10px;">
        <label>Sửa Fullname: </label>
        <input v-model="fullName" />
    </div>

    <button @click="updateName" style="margin-top: 10px;">
        Gán cứng "Phạm Thị C"
    </button>
  </div>
</template>

<script setup>
import { computed, ref } from "vue";

const price = ref(2000);
const quantity = ref(2);
const discountCode = ref("VUE3");

const total = computed(() => {
  return price.value * quantity.value;
});

const finalPrice = computed(() => {
  return discountCode.value == "VUE3" ? total.value - 600 : total.value;
});

const message = computed(() => {
  return total.value > 500 ? "Đơn hàng lớn (Free ship)" : "Phí ship: 30k";
});

const increment = () => quantity.value++;

const firstName = ref('Nguyễn')
const lastName = ref('Văn A')


// Writable Computed
const fullName = computed({
  // 1. GET: Khi đọc fullName -> Trả về chuỗi ghép
  get() {
    return firstName.value + ' ' + lastName.value
  },
  
  // 2. SET: Khi gán fullName = "Trần B" -> Tự tách ra update ngược lại
  set(newValue) {
    // Tách chuỗi dựa vào dấu cách
    const names = newValue.split(' ')
    
    // Phần cuối là Tên
    lastName.value = names[names.length - 1]
    
    // Phần đầu là Họ + Đệm
    firstName.value = names.slice(0, -1).join(' ')
  }
})

// Hàm test thử chức năng Set
const updateName = () => {
  // Khi dòng này chạy -> Nó sẽ nhảy vào hàm SET ở trên
  fullName.value = 'Phạm Thị C'

}
</script>

<style scoped>
.computed-box {
  border: 2px solid #42b883;
  padding: 20px;
  margin-top: 20px;
  border-radius: 8px;
}
.row {
  margin: 10px 0;
}
button {
  margin: 0 5px;
  padding: 5px 10px;
}
</style>
