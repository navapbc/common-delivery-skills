#!/usr/bin/env node
// Nava addition (not part of upstream renuo/record-demo-agent-skill).
//
// Opens a visible browser window at --url so a PERSON can sign in by hand.
// When they press Enter in the terminal, the signed-in session (cookies and
// local storage) is saved to --out. Pass that file to record.mjs with
// --storage so the demo starts already signed in. The AI never sees or types
// the password.
//
// Usage: node login.mjs --url https://staging.example.gov/login --out tmp/storage_state.json
//
// The saved file is a live session: treat it like a password and delete it
// when the recording is done.

import { mkdir } from "node:fs/promises";
import { dirname, resolve } from "node:path";
import { createInterface } from "node:readline/promises";

const argv = process.argv.slice(2);
const arg = (name, fallback) => {
  const i = argv.indexOf(`--${name}`);
  return i >= 0 && argv[i + 1] ? argv[i + 1] : fallback;
};
const url = arg("url");
const out = resolve(arg("out", "tmp/storage_state.json"));
if (!url) {
  console.error("Usage: node login.mjs --url <login-page-url> --out <storage_state.json>");
  process.exit(1);
}

let chromium;
try {
  ({ chromium } = await import("playwright"));
} catch {
  console.error("Playwright is not installed. Run `npm install` and `npx playwright install chromium` in this folder.");
  process.exit(2);
}

const browser = await chromium.launch({ headless: false, executablePath: process.env.CHROME_BIN });
const context = await browser.newContext({ viewport: { width: 1280, height: 800 } });
const page = await context.newPage();
await page.goto(url);

console.error("\nA browser window is open. Sign in there yourself.");
const rl = createInterface({ input: process.stdin, output: process.stderr });
await rl.question("When you can see the app signed in, come back here and press Enter… ");
rl.close();

await mkdir(dirname(out), { recursive: true });
await context.storageState({ path: out });
await browser.close();
console.error(`Saved signed-in session to ${out} (delete it after recording).`);
