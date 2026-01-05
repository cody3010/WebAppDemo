# 1. Chọn Base Image có sẵn Node.js (bản Alpine siêu nhẹ, <50MB)
FROM node:18-alpine

# 2. Định nghĩa người bảo trì (Optional)
LABEL MAINTAINER="abc@gmail.com"

# 3. Thiết lập thư mục làm việc mặc định
# (Thay thế cho việc phải gõ lệnh "cd /src" liên tục)
WORKDIR /src

# 4. Copy file package.json trước để tận dụng Cache
# Bước này giúp: Nếu code thay đổi nhưng thư viện không đổi -> Docker bỏ qua bước npm install -> Build siêu nhanh
COPY package*.json ./

# 5. Cài đặt thư viện
RUN npm install

# 6. Bây giờ mới copy toàn bộ mã nguồn vào
COPY . .

# 7. Mở port
EXPOSE 8080

# 8. Chạy ứng dụng
# Dùng định dạng mảng [] (Exec form) giúp Docker quản lý tiến trình tốt hơn
CMD ["node", "app.js"]