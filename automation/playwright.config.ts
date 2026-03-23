import { defineConfig, devices } from '@playwright/test';

export default defineConfig({
  timeout: 90000,

  expect: {
    timeout: 10000,
  },

  testDir: './tests',
  fullyParallel: false,
  forbidOnly: !!process.env.CI,
  retries: 2,
  workers: 1,

  reporter: [['html'], ['list']],

  use: {
    actionTimeout: 20000,
    navigationTimeout: 60000,
    baseURL: 'https://www.kasa.live',
    headless: true,
    trace: 'on-first-retry',
    screenshot: 'only-on-failure',
    video: 'retain-on-failure',
    viewport: { width: 1440, height: 900 },
    ignoreHTTPSErrors: true,
  },

  projects: [
    {
      name: 'chromium',
      use: {
        ...devices['Desktop Chrome'],
      },
    },
  ],
});