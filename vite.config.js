import { defineConfig } from "vite";
import vue from "@vitejs/plugin-vue";
import path from "path";

// https://vite.dev/config/
export default defineConfig({
  plugins: [vue()],
  // 2. RESOLVE: Cấu hình đường dẫn tắt (Alias)
  // Giúp em viết import ngắn gọn. VD: import X from '@/components/X'
  // thay vì import X from '../../components/X'
  resolve: {
    alias: {
      "@": path.resolve(__dirname, "./src"),
    },
  },

  server: {
    host: true, // Quan trọng: Cho phép Docker map port ra ngoài
    port: 5173, // Cố định port
    watch: {
      usePolling: true, // Quan trọng cho Docker trên Mac/Windows để nhận Hot Reload
    },
  },
});
