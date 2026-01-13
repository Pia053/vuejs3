# Buổi 2: Computed, Watch & The Vue Flow

## 1. Computed Properties (Kẻ lười biếng thông minh)

- **Chức năng:** Tạo dữ liệu mới từ dữ liệu cũ.
- **Đặc điểm:**
  - **Cached:** Chỉ tính lại khi biến phụ thuộc thay đổi.
  - **Lazy:** Chỉ chạy khi có người cần dùng (Template render).
  - **Read-only:** Mặc định chỉ đọc. (Muốn sửa phải dùng `get/set`).

## 2. Watchers (Điệp viên báo động)

- **Chức năng:** Thực hiện hành động (Side effect) khi dữ liệu đổi (Gọi API, log, save...).
- **Phân loại:**
  - `watch(source, callback)`: Theo dõi chính xác, có giá trị cũ/mới.
  - `watchEffect(callback)`: Tự động theo dõi mọi biến bên trong, chạy ngay lập tức 1 lần.
- **Lưu ý:**
  - **Batching:** Vue gom nhiều thay đổi lại để update DOM 1 lần.
  - **Timing:** Mặc định Watch chạy **TRƯỚC** khi DOM update.
  - Muốn truy cập DOM mới? Dùng `{ flush: 'post' }` hoặc `nextTick()`.
  - **Deep:** Dùng `{ deep: true }` để theo dõi sâu bên trong Object (Tốn tài nguyên).

## 3. Quy trình chạy (The Grand Flow)

1. **Change:** Em đổi `count = 2`.
2. **Watch:** Chạy ngay lập tức.
3. **Render:** Vue tạo DOM ảo mới.
   - Lúc này mới gọi **Computed** để lấy số liệu.
4. **Patch:** Cập nhật DOM thật (Màn hình thay đổi).

## 4. Bài tập về nhà (Ngủ dậy làm)

Tự viết lại một component **Đồng hồ đếm ngược**:

- Có input nhập số phút (Ví dụ: 5 phút).
- Nút Start.
- Dùng `watch` để trừ thời gian mỗi giây.
- Dùng `computed` để format hiển thị dạng `05:00`, `04:59`...
- Khi về 00:00 thì hiện thông báo "Hết giờ".
