📝 TỔNG KẾT BUỔI 1: Environment & Architecture

# Buổi 1: Xây dựng Móng & Môi trường (Environment Setup)

*Ngày học: Thứ 3*

## 1. Vite vs Webpack

-   **Vite ("Nhanh"):**
    -   Sử dụng cơ chế **Native ES Modules** (trình duyệt tự tải file
        khi cần).
    -   Server khởi động gần như tức thì bất kể dự án lớn cỡ nào.
    -   **Hot Module Replacement (HMR):** Sửa code -\> Cập nhật ngay lập
        tức mà không reload trang.

## 2. Cấu trúc thư mục Vue 3 (Scalable Structure)

Dành cho dự án thực tế, dễ mở rộng và bảo trì:

  -----------------------------------------------------------------------
  Thư mục                             Chức năng
  ----------------------------------- -----------------------------------
  `src/components/`                   "Dumb" components (Nút, Ô nhập
                                      liệu, Card...). Chỉ hiển thị, nhận
                                      props.

  `src/views/`                        Các trang màn hình chính (Home,
                                      About). Kết nối Router.

  `src/layouts/`                      Bố cục trang (Header + Sidebar +
                                      Footer).

  `src/composables/`                  **(Core)** Chứa logic tái sử dụng
                                      (Composition API).

  `src/stores/`                       Quản lý State toàn cục (Pinia).

  `src/utils/`                        Các hàm tiện ích thuần túy (Format
                                      tiền, date...).
  -----------------------------------------------------------------------

## 3. Docker Development Setup (Vue 3 + Vite)

### File: `Dockerfile`

Lưu ý: Phải dùng Node version tương thích với Vite mới nhất (Node 20+
hoặc 22+).

``` dockerfile
# Sử dụng bản Node mới nhất (Alpine cho nhẹ)
FROM node:22-alpine

WORKDIR /app

# Copy package để tận dụng Docker cache
COPY package*.json ./
RUN npm install

# Copy source code
COPY . .

# Mở port Vite
EXPOSE 5173

# Quan trọng: --host để map port ra ngoài container
CMD ["npm", "run", "dev", "--", "--host"]
```

### File: `docker-compose.yml`

``` yaml
version: '3.8'
services:
  vue-dev:
    build: .
    ports:
      - "5173:5173"
    volumes:
      - .:/app             # Sync code từ máy thật -> container (Hot Reload)
      - /app/node_modules  # Giữ lại node_modules của container (Tránh xung đột)
```

### Các lệnh Docker thường dùng:

-   `docker-compose up`: Chạy dự án.
-   `docker-compose up --build`: Chạy và ép build lại (Dùng khi sửa
    Dockerfile hoặc cài thêm thư viện mới).
-   `docker-compose run --rm vue-dev npm install`: Cài lại thư viện trực
    tiếp vào volume (Fix lỗi thiếu node_modules).
