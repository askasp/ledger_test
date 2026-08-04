import { chromium } from 'playwright';
import * as fs from 'fs';

const browser = await chromium.launch();
const page = await browser.newPage();
await page.setViewportSize({ width: 1280, height: 800 });
await page.goto('http://localhost:5000/', { waitUntil: 'networkidle' });
await page.screenshot({ path: '/home/aksel/git/ledger_test/app_screenshot.png', fullPage: false, type: 'png' });
console.log('Screenshot saved to /home/aksel/git/ledger_test/app_screenshot.png');
await browser.close();
