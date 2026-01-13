# So sánh Computed & Watch và Luồng Chạy Vue 3

_Last updated: Session 4_

## 1. Bảng so sánh "Thần Thánh" (Computed vs Watch)

| Tiêu chí           | Computed (Tính toán)                              | Watch (Theo dõi)                                   |
| :----------------- | :------------------------------------------------ | :------------------------------------------------- |
| **Bản chất**       | Tạo ra dữ liệu mới từ dữ liệu cũ.                 | Thực hiện hành động khi dữ liệu đổi.               |
| **Cơ chế**         | **Lazy (Lười):** Chỉ chạy khi có ai đó dùng nó.   | **Eager (Hăng hái):** Chạy ngay khi biến đổi.      |
| **Cache (Bộ nhớ)** | **CÓ.** Chỉ tính lại khi biến phụ thuộc đổi.      | **KHÔNG.** Chạy lại mỗi lần kích hoạt.             |
| **Side Effect**    | ❌ **Không nên.** (Không gọi API, không sửa DOM). | ✅ **Dùng để:** Gọi API, Log, Timer, DOM mutation. |
| **Kết quả**        | Phải `return` một giá trị.                        | Không cần return.                                  |
| **Ví dụ**          | `fullName = firstName + lastName`                 | "Khi `userId` đổi -> Gọi API lấy user mới"         |

---

## 2. Các chiến thuật Watch (Best Practices)

### a. Các cú pháp chuẩn

1. **Ref đơn:** `watch(count, (newVal) => ...)`
2. **Một thuộc tính Reactive:** `watch(() => state.prop, ...)` (✅ Khuyên dùng)
3. **Cả Object Reactive:** `watch(state, ...)` (⚠️ Auto Deep, New = Old)
4. **Nhiều biến:** `watch([a, b], ...)`

### b. Các Options quan trọng

- **`immediate: true`**: Chạy ngay lập tức lúc khởi tạo (Setup), không chờ thay đổi.
  - _Dùng khi:_ Fetch data lần đầu tiên khi vào trang.
- **`deep: true`**: Theo dõi sâu bên trong Object/Array (với Ref).
  - _Lưu ý:_ Tốn tài nguyên, dùng cẩn thận.
- **`flush: 'post'`**: Chạy sau khi DOM đã update.
  - _Dùng khi:_ Cần truy cập phần tử HTML mới sau khi dữ liệu đổi.

---

## 3. Luồng chạy của Vue (The Execution Flow)

Đây là thứ tự chính xác từng mili-giây khi một component hoạt động.

### Giai đoạn 1: Khởi tạo (SETUP)

1. **Script chạy:** Đọc từ trên xuống dưới.
2. Khởi tạo `ref`, `reactive`.
3. Khởi tạo `computed` (Nhưng **chưa tính toán**, chỉ khai báo).
4. Đăng ký `watch`.
   - _Nếu có `immediate: true`:_ Watch chạy ngay lập tức ở bước này.

### Giai đoạn 2: Render Lần Đầu (MOUNT)

1. Template bắt đầu vẽ.
2. Template gọi biến `computed`.
3. `computed` tính toán giá trị lần đầu -> Cache lại.
4. DOM hiện lên màn hình.

### Giai đoạn 3: Cập nhật (UPDATE LOOP) - Quan trọng nhất!

Giả sử em gán: `count.value++`

1. **State Change:** Giá trị trong JS thay đổi.
2. **Watch Trigger:** `watch` chạy callback NGAY LẬP TỨC (Mặc định).
   - _Mục đích:_ Để xử lý logic nghiệp vụ trước khi tốn công vẽ lại giao diện.
3. **Queue Job:** Vue xếp lịch "Chuẩn bị vẽ lại nhé".
4. **Render Function (Vẽ lại):**
   - Vue tạo bản vẽ mới (Virtual DOM).
   - Trong lúc vẽ, nó gặp `{{ computedVal }}`.
   - Nó hỏi Computed: "Có giá trị mới chưa?".
   - Computed thấy `count` đã đổi -> Tính lại giá trị mới -> Trả về Template.
5. **Patch (Update DOM):**
   - Vue đè bản vẽ mới lên bản vẽ cũ.
   - **Màn hình thay đổi.** (Người dùng nhìn thấy số mới).
6. **Post Watch / nextTick:**
   - Các hàm `watch({ flush: 'post' })` hoặc `nextTick()` chạy ở đây.

---

## 4. Sơ đồ tóm tắt (Mental Model)

```mermaid
graph TD
    A[Dữ liệu thay đổi] --> B{Có Watcher không?}
    B -- Có --> C[Chạy Watch Callback]
    B -- Không --> D[Render Template]
    C --> D
    D --> E{Có dùng Computed?}
    E -- Có --> F[Computed tính toán lại]
    E -- Không --> G[Tiếp tục Render]
    F --> G
    G --> H[Cập nhật DOM thật]
    H --> I[Chạy nextTick / Watch Post]
```

# 🧠 Vue 3 Watcher: Những Nguyên Tắc Cốt Lõi

Tài liệu tổng hợp cơ chế hoạt động, chiến lược so sánh và cách sử dụng `deep` trong Vue 3.

---

## 1. Cơ Chế Hoạt Động Của Watch (The Core Mechanism)

Watch không phải là phép thuật, nó là một quy trình **"Lưu trữ & So sánh"**:

1.  **Snapshot (Chụp ảnh):** Mỗi khi chạy, Watcher chạy hàm getter `() => value` để lấy dữ liệu hiện tại.
2.  **Caching (Lưu trữ):** Nó lưu giá trị này lại làm "bằng chứng" (`oldValue`).
3.  **Comparison (So sánh):** Khi có tín hiệu thay đổi, nó chạy lại hàm getter để lấy `newValue`.
4.  **Trigger (Kích hoạt):**
    - Nếu `newValue !== oldValue` $\rightarrow$ Chạy Callback (Hàm xử lý của bạn).
    - Nếu `newValue === oldValue` $\rightarrow$ Bỏ qua, không làm gì cả.

> **💡 Hiểu sâu:** Đây là lý do ta cần dùng `() => ({ ...obj })`. Để tạo ra một object mới (new reference), giúp phép so sánh `!==` trả về `true`.

---

## 2. Chiến Lược "Deep Watch" (Khi nào cần?)

`deep: true` là lệnh bắt Vue phải duyệt qua toàn bộ cây dữ liệu (Nested Properties).

### ✅ Trường hợp CẦN `deep: true`:

1.  **Khi dùng Getter Copy Object:**
    ```javascript
    // Toán tử ... chỉ copy nông. Nếu filters có chứa mảng/object con,
    // Vue sẽ không biết bên trong đó thay đổi nếu thiếu deep.
    watch(() => ({ ...filters }), callback, { deep: true });
    ```
2.  **Khi Watch một Ref chứa Object/Mảng:**
    ```javascript
    const list = ref([]);
    // Ref chỉ theo dõi .value. Muốn biết khi .push()/.splice() -> Cần deep
    watch(list, callback, { deep: true });
    ```
3.  **Khi Watch 1 thuộc tính con là Object:**
    ```javascript
    // Muốn biết khi user.name đổi, dù chỉ watch state.user
    watch(() => state.user, callback, { deep: true });
    ```

### ❌ Trường hợp KHÔNG CẦN `deep: true`:

1.  **Khi Watch trực tiếp Reactive Object (Auto Deep):**
    ```javascript
    const state = reactive({ ... })
    // Vue tự động bật deep (Nhưng nhược điểm là oldVal === newVal)
    watch(state, callback)
    ```
2.  **Khi Watch các giá trị nguyên thủy (Primitive):**
    ```javascript
    // Số, Chuỗi, Boolean -> Thay đổi là thay đổi giá trị -> Vue tự biết
    watch(() => state.page, callback);
    watch(() => state.search, callback);
    ```

---

## 3. Bảng Tra Cứu Nhanh (Cheat Sheet)

| Tình huống                              | Cách viết tối ưu                                 | Cần Deep? | Lấy được OldVal? |
| :-------------------------------------- | :----------------------------------------------- | :-------- | :--------------- |
| **Reactive đơn giản** (chỉ số, chuỗi)   | `watch(() => ({...state}), cb)`                  | ❌ Không  | ✅ Có            |
| **Reactive phức tạp** (có mảng/obj con) | `watch(() => ({...state}), cb, { deep: true })`  | ✅ Có     | ✅ Có            |
| **Chỉ 1 thuộc tính số/chuỗi**           | `watch(() => state.prop, cb)`                    | ❌ Không  | ✅ Có            |
| **Chỉ 1 thuộc tính là Object**          | `watch(() => state.objProp, cb, { deep: true })` | ✅ Có     | ✅ Có            |
| **Muốn chạy ngay khi F5**               | Thêm `{ immediate: true }`                       | -         | -                |

---

## 4. Lời Khuyên "Vàng" (Best Practice)

Để tránh bug và hiệu năng kém, hãy luôn tự hỏi 2 câu trước khi viết Watch:

1.  _"Mình có cần giá trị Cũ (Old Value) để so sánh không?"_

    - Có $\rightarrow$ Dùng `() => ({ ...obj })`.
    - Không $\rightarrow$ Dùng trực tiếp `obj` (nhưng cẩn thận logic).

2.  _"Mình đang theo dõi cái vỏ hay cái ruột?"_
    - Cái vỏ (Thay thế biến) $\rightarrow$ Không cần deep.
    - Cái ruột (Sửa thuộc tính con, push mảng) $\rightarrow$ Cần `deep: true`.

# 🧠 Vue 3 Watcher: Những Nguyên Tắc Cốt Lõi (Bản Full)

Tài liệu tổng hợp cơ chế hoạt động, chiến lược so sánh và cách sử dụng Watch trong Vue 3.

---

## 1. Cơ Chế Hoạt Động Căn Bản

Watch là quy trình **"Lưu trữ & So sánh"**:

1.  **Snapshot:** Chạy hàm getter `() => value` để lấy dữ liệu.
2.  **Caching:** Lưu giá trị lại (`oldValue`).
3.  **Trigger:** Khi có biến đổi, chạy lại getter lấy `newValue`. Nếu `newValue !== oldValue` -> Chạy Callback.

> **💡 Mẹo:** Dùng `() => ({ ...obj })` để tạo bản copy mới, giúp phép so sánh hoạt động đúng với Object.

---

## 2. Chiến Lược "Deep Watch"

`deep: true` bắt Vue duyệt qua toàn bộ cây dữ liệu (Nested Properties).

| Trường hợp                              | Cấu hình     | Lý do                                                   |
| :-------------------------------------- | :----------- | :------------------------------------------------------ |
| **Dùng Copy Object** `() => ({...obj})` | `deep: true` | Vì `{...}` chỉ copy nông, cần deep để soi mảng/obj con. |
| **Watch Ref chứa Object**               | `deep: true` | Ref chỉ soi `.value`, cần deep để soi ruột.             |
| **Watch Reactive trực tiếp**            | (Tự động)    | Vue tự bật deep mặc định.                               |
| **Watch biến nguyên thủy** (số, chuỗi)  | Không cần    | Giá trị thay đổi là biết ngay.                          |

---

## 3. Bảng Tra Cứu Nhanh (Cheat Sheet)

| Tình huống             | Cách viết tối ưu                                | OldVal có khác NewVal? |
| :--------------------- | :---------------------------------------------- | :--------------------- |
| **Reactive đơn giản**  | `watch(() => ({...state}), cb)`                 | ✅ Có (Khuyên dùng)    |
| **Reactive phức tạp**  | `watch(() => ({...state}), cb, { deep: true })` | ✅ Có (Khuyên dùng)    |
| **Reactive trực tiếp** | `watch(state, cb)`                              | ❌ Không (New === Old) |
| **1 thuộc tính con**   | `watch(() => state.prop, cb)`                   | ✅ Có                  |
| **Chạy ngay khi Load** | Thêm `{ immediate: true }`                      | -                      |

---

## 4. Workflow Filter/Search Tối Ưu

```javascript
watch(
  () => ({ ...filters }),
  (newVal, oldVal) => {
    // Logic Reset Page Thông Minh
    // Chỉ reset khi user đổi filter khác (Search/Status)
    if (newVal.page === oldVal?.page) {
      // TRƯỜNG HỢP A: Đang ở trang 5 -> Về 1
      if (filters.page !== 1) {
        filters.page = 1;
        return; // Dừng lại, đợi lần watch sau (do page đổi) rồi mới fetch
      }

      // TRƯỜNG HỢP B: Đang ở trang 1 sẵn rồi -> Không cần reset, cứ chạy xuống fetch luôn
    }

    // 3. Logic Call API (Chạy xuống đây nếu không bị return)
    fetchData();
  },
  { deep: true, immediate: true }
);
```
