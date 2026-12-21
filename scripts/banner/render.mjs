// docs/images/banner.png ni scripts/banner/banner.html dan yaratadi (2x oʻlchamda).
// Talab: Node.js va Playwright (Chromium bilan):
//   npm i -D playwright && npx playwright install chromium
//   node scripts/banner/render.mjs
import { chromium } from "playwright";
import { fileURLToPath, pathToFileURL } from "node:url";
import path from "node:path";

const root = path.resolve(path.dirname(fileURLToPath(import.meta.url)), "../..");
const browser = await chromium.launch();
const page = await browser.newPage({ viewport: { width: 1280, height: 400 }, deviceScaleFactor: 2 });
await page.goto(pathToFileURL(path.join(root, "scripts/banner/banner.html")).href);
await page.evaluate(() => document.fonts.ready);
await page.locator("#banner").screenshot({ path: path.join(root, "docs/images/banner.png") });
await browser.close();
console.log("docs/images/banner.png yozildi");
