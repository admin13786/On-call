import { defineConfig } from 'vite'
import vue from '@vitejs/plugin-vue'

export default defineConfig({
  plugins: [vue()],
  build: {
    assetsDir: 'static'
  },
  server: {
    proxy: {
      '/api': 'http://localhost:9900',
      '/health': 'http://localhost:9900'
    }
  }
})
