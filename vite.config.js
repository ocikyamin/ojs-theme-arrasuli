import { defineConfig } from 'vite';
import vue from '@vitejs/plugin-vue';
import { resolve } from 'path';

export default defineConfig({
  plugins: [vue()],
  base: './',
  publicDir: false,
  build: {
    outDir: 'resources/dist',
    emptyOutDir: true,
    manifest: false,
    sourcemap: false,
    cssCodeSplit: false,
    rollupOptions: {
      input: resolve(__dirname, 'resources/src/js/main.js'),
      output: {
        format: 'iife',
        entryFileNames: 'theme.js',
        assetFileNames: (assetInfo) => {
          const name = assetInfo.name || '';
          if (name.endsWith('.css')) return 'app.css';
          if (/\.(woff2?|ttf|eot|svg)$/.test(name)) return 'fonts/[name][extname]';
          if (/\.(png|jpg|jpeg|webp|gif)$/.test(name)) return 'images/[name][extname]';
          return '[name][extname]';
        },
        inlineDynamicImports: true,
      },
    },
  },
});
