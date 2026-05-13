import { defineConfig } from 'vite'
import path from 'path'
import tailwindcss from '@tailwindcss/vite'
import react from '@vitejs/plugin-react'

// Stub plugin so `figma:asset/...` imports don't break the local build
function figmaAssetPlugin() {
  return {
    name: 'figma-asset-stub',
    resolveId(id: string) {
      if (id.startsWith('figma:asset/')) return id;
    },
    load(id: string) {
      if (id.startsWith('figma:asset/')) {
        // Return a transparent 1×1 PNG data URL as a fallback
        return `export default "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg=="`;
      }
    },
  };
}

export default defineConfig({
  plugins: [
    react(),
    tailwindcss(),
    figmaAssetPlugin(),
  ],
  resolve: {
    alias: {
      '@': path.resolve(__dirname, './src'),
      '/utils': path.resolve(__dirname, './utils'),
    },
  },
  assetsInclude: ['**/*.svg', '**/*.csv'],
})
