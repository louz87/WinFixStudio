const { app, BrowserWindow, ipcMain, shell } = require('electron');
const { autoUpdater } = require('electron-updater');
const path = require('path');
const https = require('https');
const fs = require('fs');
const { spawn } = require('child_process');

const GUMROAD_PRODUCT_ID = "rCB39zmQF-eeriQFhQ73hw==";
const GUMROAD_ACCESS_TOKEN = "RMFaN32KC2kbUfk7B2K-eu1I2u6zJC3UYgDtdnVHUig";

let licenseFilePath = null;
let mainWindow;
let isCheckingUpdate = false;

autoUpdater.autoDownload = false;
autoUpdater.autoInstallOnAppQuit = true;

function getLicenseFilePath() {
  if (!licenseFilePath) {
    licenseFilePath = path.join(app.getPath('userData'), 'license.json');
  }
  return licenseFilePath;
}

function sendToRenderer(channel, payload) {
  if (mainWindow && !mainWindow.isDestroyed() && mainWindow.webContents) {
    mainWindow.webContents.send(channel, payload);
  }
}

async function checkForUpdates(manual = false) {
  if (!app.isPackaged) {
    if (manual) sendToRenderer('UPDATE_STATUS', { state: 'dev' });
    return { ok: false, reason: 'dev' };
  }
  if (isCheckingUpdate) return { ok: false, reason: 'busy' };

  isCheckingUpdate = true;
  try {
    await autoUpdater.checkForUpdates();
    return { ok: true };
  } catch (err) {
    sendToRenderer('UPDATE_ERROR', err && err.message ? err.message : 'Update check failed');
    return { ok: false, reason: 'error' };
  } finally {
    isCheckingUpdate = false;
  }
}

function verifyGumroadLicense(licenseKey) {
  return new Promise((resolve) => {
    const postData = new URLSearchParams({
      product_id: GUMROAD_PRODUCT_ID,
      license_key: licenseKey.trim(),
      access_token: GUMROAD_ACCESS_TOKEN
    }).toString();

    const options = {
      hostname: 'api.gumroad.com',
      port: 443,
      path: '/v2/licenses/verify',
      method: 'POST',
      headers: {
        'Authorization': `Bearer ${GUMROAD_ACCESS_TOKEN}`,
        'Content-Type': 'application/x-www-form-urlencoded',
        'Content-Length': Buffer.byteLength(postData)
      }
    };

    const req = https.request(options, (res) => {
      let body = '';
      res.on('data', (chunk) => { body += chunk; });
      res.on('end', () => {
        try {
          const response = JSON.parse(body);
          if (response.success && response.purchase && !response.purchase.refunded && !response.purchase.chargebacked) {
            resolve({ valid: true, purchase: response.purchase });
          } else {
            resolve({
              valid: false,
              message: response.message || 'مفتاح الترخيص غير صالح أو غير موجود.'
            });
          }
        } catch (err) {
          resolve({ valid: false, message: 'خطأ في معالجة البيانات القادمة من السيرفر.' });
        }
      });
    });

    req.on('error', () => {
      resolve({ valid: false, message: 'تعذر الاتصال بخادم Gumroad. تحقق من اتصال الإنترنت.' });
    });

    req.write(postData);
    req.end();
  });
}

function isLocallyActivated() {
  try {
    const filePath = getLicenseFilePath();
    if (fs.existsSync(filePath)) {
      const data = JSON.parse(fs.readFileSync(filePath, 'utf8'));
      return Boolean(data && data.activated === true);
    }
  } catch (e) {
    return false;
  }
  return false;
}

function resolveScriptPath(fileName) {
  const safeName = path.basename(fileName || '');
  if (!safeName) return null;

  const candidates = [
    path.join(process.resourcesPath, 'Scripts', safeName),
    path.join(__dirname, 'Scripts', safeName),
    path.join(app.getAppPath(), 'Scripts', safeName)
  ];

  return candidates.find((candidate) => fs.existsSync(candidate)) || null;
}

function createMainWindow() {
  mainWindow = new BrowserWindow({
    width: 1280,
    height: 850,
    minWidth: 1024,
    minHeight: 700,
    icon: path.join(__dirname, 'icon.ico'),
    frame: true,
    resizable: true,
    webPreferences: {
      nodeIntegration: true,
      contextIsolation: false
    }
  });

  mainWindow.setMenu(null);
  mainWindow.loadFile('index.html');

  mainWindow.webContents.setWindowOpenHandler(({ url }) => {
    shell.openExternal(url);
    return { action: 'deny' };
  });

  mainWindow.webContents.on('did-finish-load', () => {
    if (!isLocallyActivated()) {
      sendToRenderer('REQUIRE_ACTIVATION');
    } else {
      setTimeout(() => checkForUpdates(false), 4000);
    }
  });
}

ipcMain.handle('RUN_SCRIPT_SILENT', (event, payload) => {
  return new Promise((resolve) => {
    const fileName = typeof payload === 'string' ? payload : payload?.fileName;
    const lang = typeof payload === 'object' && payload?.lang ? payload.lang : 'ar';
    const dnsMode = typeof payload === 'object' && payload?.dnsMode ? payload.dnsMode : 'cloudflare';

    const scriptPath = resolveScriptPath(fileName);
    if (!scriptPath) {
      return resolve({ success: false, code: 'missing', fileName: path.basename(fileName || '') });
    }

    const child = spawn(
      'cmd.exe',
      ['/c', 'start', '""', 'cmd.exe', '/k', `"${scriptPath}"`],
      {
        cwd: path.dirname(scriptPath),
        env: { ...process.env, WINFIX_LANG: lang, WINFIX_DNS_MODE: dnsMode },
        windowsVerbatimArguments: true,
        detached: true,
        stdio: 'ignore'
      }
    );

    child.unref();
    resolve({ success: true });
  });
});

autoUpdater.on('checking-for-update', () => {
  sendToRenderer('UPDATE_STATUS', { state: 'checking' });
});

autoUpdater.on('update-available', (info) => {
  sendToRenderer('UPDATE_AVAILABLE_PROMPT', info.version);
});

autoUpdater.on('update-not-available', () => {
  sendToRenderer('UPDATE_STATUS', { state: 'latest' });
});

autoUpdater.on('download-progress', (progress) => {
  sendToRenderer('UPDATE_PROGRESS', {
    percent: Math.round(progress.percent || 0)
  });
});

autoUpdater.on('error', (err) => {
  sendToRenderer('UPDATE_ERROR', err && err.message ? err.message : 'Update error');
});

autoUpdater.on('update-downloaded', (info) => {
  sendToRenderer('UPDATE_DOWNLOADED', info && info.version ? info.version : '');
});

ipcMain.handle('CHECK_FOR_UPDATES_MANUAL', async () => {
  return checkForUpdates(true);
});

ipcMain.handle('START_UPDATE_DOWNLOAD', async () => {
  try {
    await autoUpdater.downloadUpdate();
    return { ok: true };
  } catch (err) {
    const message = err && err.message ? err.message : 'Download failed';
    sendToRenderer('UPDATE_ERROR', message);
    return { ok: false, error: message };
  }
});

ipcMain.handle('RESTART_AND_INSTALL', () => {
  autoUpdater.quitAndInstall(false, true);
});

ipcMain.handle('VERIFY_LICENSE_KEY', async (event, licenseKey) => {
  const result = await verifyGumroadLicense(licenseKey);

  if (result.valid) {
    fs.writeFileSync(getLicenseFilePath(), JSON.stringify({
      activated: true,
      key: licenseKey,
      email: result.purchase ? result.purchase.email : '',
      date: new Date().toISOString()
    }));
    setTimeout(() => checkForUpdates(false), 2000);
  }

  return result;
});

app.whenReady().then(() => {
  if (app.isPackaged) {
    autoUpdater.setFeedURL({
      provider: 'github',
      owner: 'louz87',
      repo: 'WinFixStudio'
    });
  }

  createMainWindow();

  app.on('activate', () => {
    if (BrowserWindow.getAllWindows().length === 0) createMainWindow();
  });
});

app.on('window-all-closed', () => {
  if (process.platform !== 'darwin') app.quit();
});