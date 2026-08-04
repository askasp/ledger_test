import { defineConfig } from '@playwright/test';

export default defineConfig({
  use: {
    baseURL: 'http://localhost:5000',
    screenshot: 'on',
    trace: 'on-first-retry',
  },
  testDir: './test',
  testMatch: '*.spec.js',
  fullyParallel: true,
});
