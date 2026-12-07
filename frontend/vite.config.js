import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// Le backend autorise CORS pour http://localhost:* (voir CorsConfig.java)
export default defineConfig({
  plugins: [react()],
  server: { port: 5173 },
})
