# 1. Chọn hệ điều hành nền (Base Image) có sẵn Node.js
# Dùng bản alpine cho nhẹ (như mì ăn liền)
FROM node:22-alpine

# 2. Tạo thư mục làm việc bên trong container
WORKDIR /app

# 3. Copy file package.json vào trước để cài thư viện
# (Làm bước này riêng để tận dụng Cache của Docker, build lại cho nhanh)
COPY package*.json ./

# 4. Cài đặt thư viện bên trong container
RUN npm install

# 5. Copy toàn bộ code từ máy em vào trong container
COPY . .

# 6. Mở cổng 5173 (Cổng mặc định của Vite)
EXPOSE 5173

# 7. Câu lệnh chạy server khi container khởi động
# Quan trọng: --host để cho phép truy cập từ bên ngoài container
CMD ["npm", "run", "dev", "--", "--host"]