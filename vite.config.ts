import { defineConfig } from "vite";
import react from "@vitejs/plugin-react-swc";
import path from "path";

/**
 * Vite config for XAMPP + PHP backend.
 *
 * During development (`npm run dev`):
 *   - React runs on http://localhost:5173
 *   - /BizTrack_Project/api/* requests are proxied to XAMPP Apache
 *
 * For production:
 *   - Run `npm run build` → put the contents of `dist/` into
 *     your XAMPP htdocs folder alongside the `api/` folder.
 */
export default defineConfig({
  plugins: [react()],
  resolve: {
    alias: {
      "@": path.resolve(__dirname, "./client"),
      "@shared": path.resolve(__dirname, "./shared"),
    },
  },
  root: ".",
  build: {
    outDir: "dist",
  },
  server: {
    port: 5173,
    proxy: {
      // Proxy BizTrack_Project API requests to XAMPP (Apache on port 80)
      "/BizTrack_Project/api": {
        target: "http://localhost",
        changeOrigin: true,
        secure: false,
      },
    },
  },
});
