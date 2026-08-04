import { test, expect } from '@playwright/test';

test.use({
  timeout: 10000,
  baseURL: 'http://localhost:5000'
});

test('Board view renders', async ({ page }) => {
  await page.goto('/');
  
  await expect(page.getByRole('heading', { name: 'Board' })).toBeVisible();
  await expect(page.getByText('fri 31 jul · by assignee')).toBeVisible();
});

test('Assignee chips render correctly', async ({ page }) => {
  await page.goto('/');
  
  await expect(page.getByText('Halvor').first()).toBeVisible();
  await expect(page.getByText('Mari').first()).toBeVisible();
  await expect(page.getByText('Jonas').first()).toBeVisible();
  await expect(page.getByText('Claude').first()).toBeVisible();
});

test('IN PROGRESS sections visible', async ({ page }) => {
  await page.goto('/');
  
  await expect(page.getByText('IN PROGRESS')).toHaveCount(4);
  await expect(page.getByText('UP NEXT · BY DUE')).toHaveCount(4);
});

test('Editor panel is always visible', async ({ page }) => {
  await page.goto('/');
  
  await expect(page.getByText('Untitled').first()).toBeVisible();
});

test('Due dates render correctly', async ({ page }) => {
  await page.goto('/');
  
  await expect(page.getByText('+1 today')).toHaveCount(2);
  await expect(page.getByText('+2 today')).toHaveCount(2);
  await expect(page.getByText('someday')).toHaveCount(3);
});
