/**
 * SithasoDaisy5 Guarded Interactive Journey Runner (Playwright)
 *
 * Executes a JSON journey plan against a live B4J/BANano app with fail-fast
 * postcondition checks, console/exception interception, and HTTP 4xx/5xx tracking.
 *
 * Usage:
 *   node navigate.js --url http://localhost/app --steps journey.json --out ./ux-review
 */

const fs = require('fs');
const path = require('path');

let playwright;
try {
    playwright = require('playwright');
} catch (e) {
    try {
        const globalPath = path.join(process.env.APPDATA || '', 'npm', 'node_modules', 'playwright');
        playwright = require(globalPath);
    } catch (e2) {
        console.error('ERROR: Playwright is not installed. Run `npm install -g playwright` or `npm install playwright`.');
        process.exit(2);
    }
}

function parseArgs(argv) {
    const opts = {
        url: '',
        stepsPath: '',
        outDir: './ux-review',
        timeoutMs: 15000,
        viewport: { width: 1280, height: 900 }
    };
    for (let i = 0; i < argv.length; i++) {
        const a = argv[i];
        if (a === '--url' && argv[i + 1]) opts.url = argv[++i];
        else if (a === '--steps' && argv[i + 1]) opts.stepsPath = argv[++i];
        else if (a === '--out' && argv[i + 1]) opts.outDir = argv[++i];
        else if (a === '--timeout' && argv[i + 1]) opts.timeoutMs = parseInt(argv[++i], 10) || 15000;
        else if (a === '--mobile') opts.viewport = { width: 390, height: 844 };
    }
    return opts;
}

async function runStep(page, step, opts, outDir) {
    const action = step.action;
    const selector = step.selector || '';
    const value = step.value !== undefined ? String(step.value) : '';
    const timeout = step.timeoutMs || opts.timeoutMs;

    switch (action) {
        case 'goto': {
            const target = step.url || opts.url;
            await page.goto(target, { waitUntil: 'networkidle', timeout });
            break;
        }
        case 'wait':
            if (selector) {
                await page.waitForSelector(selector, { state: step.state || 'visible', timeout });
            } else {
                await page.waitForTimeout(step.ms || 500);
            }
            break;
        case 'click':
            await page.waitForSelector(selector, { state: 'visible', timeout });
            await page.click(selector, { timeout });
            break;
        case 'fill':
            await page.waitForSelector(selector, { state: 'visible', timeout });
            await page.fill(selector, value, { timeout });
            break;
        case 'select':
            await page.waitForSelector(selector, { state: 'visible', timeout });
            await page.selectOption(selector, value, { timeout });
            break;
        case 'press':
            if (selector) {
                await page.press(selector, value || 'Enter', { timeout });
            } else {
                await page.keyboard.press(value || 'Tab');
            }
            break;
        case 'assertVisible':
            await page.waitForSelector(selector, { state: 'visible', timeout });
            break;
        case 'assertText': {
            await page.waitForSelector(selector, { state: 'attached', timeout });
            const txt = await page.textContent(selector);
            if (!txt || !txt.includes(value)) {
                throw new Error(`Expected '${selector}' to include '${value}', got '${(txt || '').trim()}'`);
            }
            break;
        }
        case 'assertUrl': {
            const current = page.url();
            if (!current.includes(value)) {
                throw new Error(`Expected URL to include '${value}', got '${current}'`);
            }
            break;
        }
        case 'screenshot': {
            const name = step.file || `step-${Date.now()}.png`;
            const targetPath = path.isAbsolute(name) ? name : path.join(outDir, 'screens', name);
            fs.mkdirSync(path.dirname(targetPath), { recursive: true });
            await page.screenshot({ path: targetPath, fullPage: true });
            break;
        }
        default:
            throw new Error(`Unsupported step action: '${action}'`);
    }

    if (step.expect && step.expect.selector) {
        await page.waitForSelector(step.expect.selector, { state: 'visible', timeout });
        if (step.expect.text !== undefined) {
            const postText = await page.textContent(step.expect.selector);
            if (!postText || !postText.includes(String(step.expect.text))) {
                throw new Error(`Postcondition failed on '${step.expect.selector}': expected '${step.expect.text}'`);
            }
        }
    }
}

async function main() {
    const opts = parseArgs(process.argv.slice(2));
    if (!opts.url || !opts.stepsPath) {
        console.error('Usage: node navigate.js --url <url> --steps <steps.json> [--out ./ux-review]');
        process.exit(2);
    }
    if (!fs.existsSync(opts.stepsPath)) {
        console.error(`ERROR: steps file not found: ${opts.stepsPath}`);
        process.exit(2);
    }

    const plan = JSON.parse(fs.readFileSync(opts.stepsPath, 'utf8'));
    const steps = Array.isArray(plan) ? plan : (plan.steps || []);
    fs.mkdirSync(opts.outDir, { recursive: true });

    const browser = await playwright.chromium.launch({ headless: true });
    const context = await browser.newContext({ viewport: opts.viewport });
    const page = await context.newPage();

    const consoleErrors = [];
    const pageErrors = [];
    const failedRequests = [];
    page.on('console', (msg) => {
        if (msg.type() === 'error') consoleErrors.push(msg.text());
    });
    page.on('pageerror', (err) => pageErrors.push(err.message));
    page.on('response', (res) => {
        if (res.status() >= 400) failedRequests.push({ url: res.url(), status: res.status() });
    });

    const results = [];
    let status = 'PASS';
    try {
        await page.goto(opts.url, { waitUntil: 'networkidle', timeout: opts.timeoutMs });
        for (let i = 0; i < steps.length; i++) {
            const step = steps[i];
            const label = step.name || `${step.action}:${step.selector || ''}`;
            await runStep(page, step, opts, opts.outDir);
            results.push({ index: i + 1, step: label, status: 'PASS' });
        }
    } catch (err) {
        status = 'FAIL';
        results.push({ index: results.length + 1, status: 'FAIL', error: err.message });
    } finally {
        await browser.close();
    }

    if (consoleErrors.length > 0 || pageErrors.length > 0 || failedRequests.length > 0) {
        status = 'FAIL';
    }

    const report = {
        status,
        url: opts.url,
        viewport: opts.viewport,
        stepResults: results,
        consoleErrors,
        pageErrors,
        failedRequests
    };
    const reportPath = path.join(opts.outDir, 'journey-report.json');
    fs.writeFileSync(reportPath, JSON.stringify(report, null, 2));
    console.log(JSON.stringify(report, null, 2));
    process.exit(status === 'PASS' ? 0 : 1);
}

main();
