<!doctype html>
<html lang="en" class="h-full">
 <head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Project Timeline Dashboard</title>
  <script src="https://cdn.tailwindcss.com/3.4.17"></script>
  <script src="https://cdn.jsdelivr.net/npm/lucide@0.263.0/dist/umd/lucide.min.js"></script>
  <script src="https://sdk.canva.com/v0/index.js"></script>
  <script src="/_sdk/element_sdk.js"></script>
  <script src="/_sdk/data_sdk.js" type="text/javascript"></script>
  <link href="https://fonts.googleapis.com/css2?family=Clash+Display:wght@400;500;600;700&amp;family=Instrument+Serif:ital@0;1&amp;family=Space+Mono:wght@400;700&amp;family=IBM+Plex+Mono:wght@400;500;600;700&amp;family=DM+Sans:wght@400;500;600;700;800&amp;family=Courier+Prime:wght@400;700&amp;family=Abril+Fatface&amp;family=Righteous&amp;display=swap" rel="stylesheet">
  <style>
html, body, #app { margin: 0; padding: 0; height: 100%; width: 100%; }
body { background: #0a0e17; color: #c8d6e5; font-family: 'Outfit', sans-serif; }
#app { display: flex; flex-direction: column; height: 100%; }
::-webkit-scrollbar { height: 10px; width: 10px; }
::-webkit-scrollbar-track { background: var(--bg, #0a0e17); }
::-webkit-scrollbar-thumb { background: var(--grid-minor, #1e2a3a); border-radius: 5px; }
::-webkit-scrollbar-thumb:hover { background: var(--grid-major, #2a3a4e); }
* { box-sizing: border-box; }
.viewport { display: flex; flex: 1; overflow: hidden; height: 100%; }
.sidebar { flex-shrink: 0; overflow: hidden; border-right: 1px solid var(--grid-minor, #1e2a3a); }
.canvas { flex: 1; overflow-x: auto; overflow-y: auto; position: relative; }
@keyframes slideIn { from { transform: translateX(400px); opacity: 0; } to { transform: translateX(0); opacity: 1; } }
@keyframes slideOut { from { transform: translateX(0); opacity: 1; } to { transform: translateX(400px); opacity: 0; } }
@keyframes spin { from { transform: rotate(0deg); } to { transform: rotate(360deg); } }
@keyframes sparkle { 0%, 100% { opacity: 0; transform: scale(0) rotate(0deg); } 50% { opacity: 1; transform: scale(1) rotate(180deg); } }
@keyframes float { 0%, 100% { transform: translateY(0px) rotate(0deg); } 50% { transform: translateY(-20px) rotate(10deg); } }
@keyframes twinkle { 0%, 100% { opacity: 0.3; } 50% { opacity: 1; } }
@keyframes rainbow-shift { 0% { background: linear-gradient(90deg, #ff1493, #ff69b4, #ffd700); } 33% { background: linear-gradient(90deg, #87ceeb, #da70d6, #ff1493); } 66% { background: linear-gradient(90deg, #ffd700, #87ceeb, #ff69b4); } 100% { background: linear-gradient(90deg, #ff1493, #ff69b4, #ffd700); } }
.sparkle-container { position: absolute; pointer-events: none; }
.sparkle { display: inline-block; animation: sparkle 1.5s ease-in-out infinite; font-size: 16px; }
.pro-mode .task-bar rect { stroke-width: 2; filter: drop-shadow(0 0 12px rgba(255,255,255,0.2)); }
  </style>
  <style>body { box-sizing: border-box; }</style>
 </head>
 <body>
  <div id="app"></div>
  <script>
window.THEMES = {
  executive: {
    name: "Executive",
    bg: "#0f0f0f",
    textPrimary: "#fafafa",
    textSecondary: "#9ca3af",
    fontPrimary: "'Clash Display', sans-serif",
    fontSecondary: "'DM Sans', sans-serif",
    gridMajor: "rgba(255, 255, 255, 0.08)",
    gridMinor: "rgba(255, 255, 255, 0.03)",
    barStyle: "solid",
    barRadius: 4,
    barHeight: 20,
    today: "#e5e7eb",
    todayWidth: 2.5,
    rowGap: 44,
    projectSpacing: 32,
    panel: "rgba(255, 255, 255, 0.04)",
    accent: "#e5e7eb",
    projectColors: [
      { fill: "#3b82f6", border: "#1e40af", shadow: "0 8px 24px rgba(59, 130, 246, 0.35)" },
      { fill: "#8b5cf6", border: "#5b21b6", shadow: "0 8px 24px rgba(139, 92, 246, 0.35)" },
      { fill: "#ec4899", border: "#831843", shadow: "0 8px 24px rgba(236, 72, 153, 0.35)" },
      { fill: "#06b6d4", border: "#0c4a6e", shadow: "0 8px 24px rgba(6, 182, 212, 0.35)" },
      { fill: "#10b981", border: "#065f46", shadow: "0 8px 24px rgba(16, 185, 129, 0.35)" }
    ]
  },
  glass: {
    name: "Glass",
    bg: "linear-gradient(135deg, #050810 0%, #0a0f1f 25%, #0f1428 50%, #0a0f1f 75%, #050810 100%)",
    textPrimary: "#e8f2ff",
    textSecondary: "#7a9cff",
    fontPrimary: "'Righteous', sans-serif",
    fontSecondary: "'DM Sans', sans-serif",
    fontHeaders: "'Righteous', sans-serif",
    gridMajor: "rgba(122, 156, 255, 0.22)",
    gridMinor: "rgba(122, 156, 255, 0.08)",
    barStyle: "glass",
    barRadius: 10,
    barHeight: 24,
    today: "#7a9cff",
    todayWidth: 2.5,
    rowGap: 50,
    projectSpacing: 38,
    panel: "rgba(122, 156, 255, 0.12)",
    accent: "#7a9cff",
    headerGlowColor: "#7a9cff",
    projectHeaderColor: "#e8f2ff",
    projectColors: [
      { fill: "rgba(59, 130, 246, 0.25)", border: "#4f9bff", shadow: "0 16px 48px rgba(79, 155, 255, 0.5), inset 0 1px 3px rgba(255,255,255,0.3), inset 0 -1px 2px rgba(0,0,0,0.2)" },
      { fill: "rgba(168, 85, 247, 0.25)", border: "#c68aff", shadow: "0 16px 48px rgba(198, 138, 255, 0.5), inset 0 1px 3px rgba(255,255,255,0.3), inset 0 -1px 2px rgba(0,0,0,0.2)" },
      { fill: "rgba(236, 72, 153, 0.25)", border: "#ff6ba3", shadow: "0 16px 48px rgba(255, 107, 163, 0.5), inset 0 1px 3px rgba(255,255,255,0.3), inset 0 -1px 2px rgba(0,0,0,0.2)" },
      { fill: "rgba(34, 211, 238, 0.25)", border: "#4ce6ff", shadow: "0 16px 48px rgba(76, 230, 255, 0.5), inset 0 1px 3px rgba(255,255,255,0.3), inset 0 -1px 2px rgba(0,0,0,0.2)" },
      { fill: "rgba(34, 197, 94, 0.25)", border: "#5ae383", shadow: "0 16px 48px rgba(90, 227, 131, 0.5), inset 0 1px 3px rgba(255,255,255,0.3), inset 0 -1px 2px rgba(0,0,0,0.2)" }
    ]
  },
  terminal: {
    name: "Terminal",
    bg: "#0a0a0a",
    textPrimary: "#00ff99",
    textSecondary: "#00d966",
    fontPrimary: "'Space Mono', monospace",
    fontSecondary: "'Courier Prime', monospace",
    gridMajor: "rgba(0, 255, 153, 0.28)",
    gridMinor: "rgba(0, 255, 153, 0.10)",
    barStyle: "outline",
    barRadius: 4,
    barHeight: 22,
    today: "#00ffcc",
    todayWidth: 3,
    rowGap: 48,
    projectSpacing: 36,
    panel: "rgba(0, 255, 153, 0.08)",
    accent: "#00ff99",
    projectColors: [
      { fill: "transparent", border: "#00ffff", shadow: "0 0 32px rgba(0, 255, 255, 0.8), inset 0 0 12px rgba(0, 255, 255, 0.3), 0 0 16px rgba(0, 255, 255, 0.4)" },
      { fill: "transparent", border: "#ff00ff", shadow: "0 0 32px rgba(255, 0, 255, 0.8), inset 0 0 12px rgba(255, 0, 255, 0.3), 0 0 16px rgba(255, 0, 255, 0.4)" },
      { fill: "transparent", border: "#00ff99", shadow: "0 0 32px rgba(0, 255, 153, 0.8), inset 0 0 12px rgba(0, 255, 153, 0.3), 0 0 16px rgba(0, 255, 153, 0.4)" },
      { fill: "transparent", border: "#ffff00", shadow: "0 0 32px rgba(255, 255, 0, 0.8), inset 0 0 12px rgba(255, 255, 0, 0.3), 0 0 16px rgba(255, 255, 0, 0.4)" },
      { fill: "transparent", border: "#ff0080", shadow: "0 0 32px rgba(255, 0, 128, 0.8), inset 0 0 12px rgba(255, 0, 128, 0.3), 0 0 16px rgba(255, 0, 128, 0.4)" }
    ]
  },
  luxury: {
    name: "Kawaii",
    bg: "linear-gradient(135deg, #fff5f9 0%, #ffe6f0 25%, #fff0f7 50%, #ffe6f0 75%, #fff5f9 100%)",
    textPrimary: "#ff1493",
    textSecondary: "#ff69b4",
    fontPrimary: "'Righteous', sans-serif",
    fontSecondary: "'DM Sans', sans-serif",
    fontHeaders: "'Righteous', sans-serif",
    gridMajor: "rgba(255, 105, 180, 0.25)",
    gridMinor: "rgba(255, 105, 180, 0.12)",
    barStyle: "solid",
    barRadius: 12,
    barHeight: 28,
    today: "#ff1493",
    todayWidth: 3,
    rowGap: 54,
    projectSpacing: 42,
    panel: "rgba(255, 192, 203, 0.2)",
    accent: "#ff69b4",
    headerGlowColor: "#ff1493",
    projectHeaderColor: "#ff1493",
    projectColors: [
      { fill: "rgba(255, 182, 193, 0.6)", border: "#ff69b4", shadow: "0 12px 32px rgba(255, 105, 180, 0.6), 0 0 20px rgba(255, 192, 203, 0.8)" },
      { fill: "rgba(255, 192, 203, 0.6)", border: "#ff1493", shadow: "0 12px 32px rgba(255, 20, 147, 0.6), 0 0 20px rgba(255, 192, 203, 0.8)" },
      { fill: "rgba(173, 216, 230, 0.6)", border: "#87ceeb", shadow: "0 12px 32px rgba(135, 206, 235, 0.6), 0 0 20px rgba(173, 216, 230, 0.8)" },
      { fill: "rgba(255, 255, 153, 0.6)", border: "#ffd700", shadow: "0 12px 32px rgba(255, 215, 0, 0.5), 0 0 20px rgba(255, 255, 153, 0.8)" },
      { fill: "rgba(221, 160, 221, 0.6)", border: "#da70d6", shadow: "0 12px 32px rgba(218, 112, 214, 0.6), 0 0 20px rgba(221, 160, 221, 0.8)" }
    ]
  }
};

window.CURRENT_THEME = "executive";

function applyTheme() {
  const t = window.THEMES[window.CURRENT_THEME];
  document.body.style.background = t.bg;
  document.body.style.fontFamily = t.fontPrimary;
  document.documentElement.style.setProperty('--bg', t.bg);
  document.documentElement.style.setProperty('--panel', t.panel);
  document.documentElement.style.setProperty('--grid-major', t.gridMajor);
  document.documentElement.style.setProperty('--grid-minor', t.gridMinor);
  document.documentElement.style.setProperty('--text-primary', t.textPrimary);
  document.documentElement.style.setProperty('--text-secondary', t.textSecondary);
  window.ROW_GAP = t.rowGap;
  window.PROJECT_SPACING = t.projectSpacing;
  styleBadge();
}

function styleBadge() {
  const badge = document.getElementById('creator-badge');
  const t = window.THEMES[window.CURRENT_THEME];
  if (!badge || !t) return;
  badge.style.fontFamily = t.fontPrimary;
  if (window.CURRENT_THEME === "executive") {
    badge.style.background = "rgba(255,255,255,0.04)";
    badge.style.color = t.textSecondary;
    badge.style.border = "1px solid rgba(255,255,255,0.08)";
    badge.style.boxShadow = "none";
  } else if (window.CURRENT_THEME === "glass") {
    badge.style.background = "rgba(255,255,255,0.05)";
    badge.style.color = t.textPrimary;
    badge.style.backdropFilter = "blur(6px)";
    badge.style.border = "1px solid rgba(255,255,255,0.15)";
    badge.style.boxShadow = "0 0 12px rgba(34,211,238,0.25)";
  } else if (window.CURRENT_THEME === "terminal") {
    badge.style.background = "#000";
    badge.style.color = "#22c55e";
    badge.style.border = "1px dashed #22c55e";
    badge.style.boxShadow = "none";
    badge.style.backdropFilter = "none";
  } else if (window.CURRENT_THEME === "luxury") {
    badge.style.background = "rgba(229,208,134,0.08)";
    badge.style.color = t.textSecondary;
    badge.style.border = "1px solid rgba(229,208,134,0.15)";
    badge.style.boxShadow = "0 4px 16px rgba(229,208,134,0.1)";
    badge.style.backdropFilter = "none";
  }
}

window.DATA = null;
window.undoStack = [];
window.redoStack = [];
let zoomLevel = 1.0;

const defaultData = {
  projects: [
    { id: 'p1', name: 'Platform Migration', color: '#06b6d4', tasks: [
      { id: 't1', name: 'Infrastructure Audit', start: '2026-01-06', end: '2026-02-14' },
      { id: 't2', name: 'Database Migration', start: '2026-02-10', end: '2026-04-04' },
      { id: 't3', name: 'API Refactor', start: '2026-03-17', end: '2026-05-23' },
      { id: 't4', name: 'Load Testing', start: '2026-05-12', end: '2026-06-20' },
      { id: 't5', name: 'Go Live', start: '2026-06-16', end: '2026-07-11' },
    ] },
    { id: 'p2', name: 'Mobile App v3', color: '#a78bfa', tasks: [
      { id: 't6', name: 'UX Research', start: '2026-01-13', end: '2026-02-21' },
      { id: 't7', name: 'UI Design', start: '2026-02-17', end: '2026-04-11' },
      { id: 't8', name: 'Core Development', start: '2026-04-01', end: '2026-07-18' },
      { id: 't9', name: 'QA & Beta', start: '2026-07-07', end: '2026-08-22' },
      { id: 't10', name: 'App Store Launch', start: '2026-08-18', end: '2026-09-12' },
    ] },
    { id: 'p3', name: 'Data Analytics Pipeline', color: '#f59e0b', tasks: [
      { id: 't11', name: 'Requirements Gathering', start: '2026-02-03', end: '2026-03-07' },
      { id: 't12', name: 'ETL Development', start: '2026-03-03', end: '2026-05-16' },
      { id: 't13', name: 'Dashboard Build', start: '2026-05-05', end: '2026-07-04' },
      { id: 't14', name: 'User Training', start: '2026-06-30', end: '2026-08-01' },
    ] },
    { id: 'p4', name: 'Security Hardening', color: '#ef4444', tasks: [
      { id: 't15', name: 'Vulnerability Assessment', start: '2026-01-20', end: '2026-03-14' },
      { id: 't16', name: 'Patch Deployment', start: '2026-03-10', end: '2026-04-25' },
      { id: 't17', name: 'Penetration Testing', start: '2026-04-21', end: '2026-06-06' },
      { id: 't18', name: 'Compliance Audit', start: '2026-06-02', end: '2026-07-25' },
    ] },
    { id: 'p5', name: 'Customer Portal Redesign', color: '#10b981', tasks: [
      { id: 't19', name: 'Stakeholder Interviews', start: '2026-03-03', end: '2026-03-28' },
      { id: 't20', name: 'Wireframing', start: '2026-03-24', end: '2026-05-02' },
      { id: 't21', name: 'Frontend Development', start: '2026-04-28', end: '2026-07-18' },
      { id: 't22', name: 'Integration Testing', start: '2026-07-14', end: '2026-08-29' },
      { id: 't23', name: 'Rollout', start: '2026-08-25', end: '2026-09-26' },
    ] },
  ]
};

const defaultConfig = {
  dashboard_title: 'Project Timeline',
  background_color: '#0a0e17',
  surface_color: '#111827',
  text_color: '#c8d6e5',
  primary_action: '#06b6d4',
  secondary_action: '#1e2a3a',
  font_family: 'Syne'
};

let EPOCH = new Date(2026, 0, 1);
const ROW_H = 40, GROUP_PAD = 24, HEADER_H = 36, SIDEBAR_W = 240, TOP_HEADER = 60, DAY_PX_BASE = 6;

function daysBetween(a, b) { return (b - a) / 86400000; }
function getX(date) { return daysBetween(EPOCH, new Date(date)) * DAY_PX_BASE * zoomLevel; }

function saveToHistory() { window.undoStack.push(JSON.parse(JSON.stringify(window.DATA))); window.redoStack = []; }
function undo() { if (window.undoStack.length === 0) return; window.redoStack.push(JSON.parse(JSON.stringify(window.DATA))); window.DATA = window.undoStack.pop(); safeRender(window.elementSdk?.config || defaultConfig); }
function redo() { if (window.redoStack.length === 0) return; window.undoStack.push(JSON.parse(JSON.stringify(window.DATA))); window.DATA = window.redoStack.pop(); safeRender(window.elementSdk?.config || defaultConfig); }

function showNotification(message, type = 'info') {
  const colors = { info: '#06b6d4', success: '#10b981', error: '#ef4444', loading: '#f59e0b' };
  const notifDiv = document.createElement('div');
  notifDiv.style.cssText = `position: fixed; bottom: 16px; right: 16px; background: ${colors[type]}; color: white; padding: 12px 16px; border-radius: 6px; font-size: 13px; z-index: 9999; animation: slideIn 0.3s ease; display: flex; align-items: center; gap: 8px; box-shadow: 0 4px 12px rgba(0,0,0,0.3);`;
  let icon = '';
  if (type === 'loading') icon = '<i data-lucide="loader" style="width:14px;height:14px;animation:spin 1s linear infinite;display:inline;"></i>';
  else if (type === 'success') icon = '<i data-lucide="check-circle" style="width:14px;height:14px;display:inline;"></i>';
  else if (type === 'error') icon = '<i data-lucide="alert-circle" style="width:14px;height:14px;display:inline;"></i>';
  else if (type === 'info') icon = '<i data-lucide="info" style="width:14px;height:14px;display:inline;"></i>';
  notifDiv.innerHTML = `${icon}<span>${message}</span>`;
  document.body.appendChild(notifDiv);
  if (type !== 'loading') {
    setTimeout(() => {
      notifDiv.style.animation = 'slideOut 0.3s ease';
      setTimeout(() => notifDiv.remove(), 300);
    }, 3000);
  }
  lucide.createIcons();
  return notifDiv;
}

function showError(message) { return showNotification(message, 'error'); }

function importJSON(data) {
  try {
    let parsed = data;
    if (Array.isArray(parsed)) { parsed = { projects: parsed }; }
    if (parsed.timeline_data) { parsed = { projects: parsed.timeline_data }; }
    if (!parsed.projects || !Array.isArray(parsed.projects)) {
      showError("Invalid JSON format — must contain projects array");
      return;
    }
    parsed.projects = parsed.projects.map((p, i) => {
      if (!p.tasks || !Array.isArray(p.tasks)) { throw new Error(`Project "${p.name || `#${i+1}`}" missing tasks array`); }
      return {
        id: p.id || `p_${i}`,
        name: p.name || `Project ${i+1}`,
        color: p.color || "#06b6d4",
        tasks: p.tasks.map((t, j) => {
          if (!t.start || !t.end) { throw new Error(`Task "${t.name}" missing start/end dates`); }
          return { id: t.id || `t_${i}_${j}`, name: t.name || "Task", start: t.start, end: t.end };
        })
      };
    });
    window.DATA = JSON.parse(JSON.stringify(parsed));
    safeRender(window.elementSdk?.config || defaultConfig);
    saveData();
    showNotification('✓ Timeline imported successfully', 'success');
    setTimeout(() => { const canvas = document.querySelector('.canvas'); if (canvas) canvas.scrollLeft = 0; }, 0);
  } catch (err) {
    showError("Import failed: " + err.message);
  }
}

function dateToInput(dateStr) {
  const d = new Date(dateStr);
  const m = String(d.getMonth() + 1).padStart(2, '0');
  const day = String(d.getDate()).padStart(2, '0');
  return `${m}/${day}/${d.getFullYear()}`;
}

function inputToDate(dateStr) {
  const parts = dateStr.split('/');
  if (parts.length !== 3) return null;
  const m = parts[0].padStart(2, '0');
  const day = parts[1].padStart(2, '0');
  const y = parts[2];
  return `${y}-${m}-${day}`;
}

let renderTimeout;
function safeRender(config) {
  clearTimeout(renderTimeout);
  renderTimeout = setTimeout(() => { render(config || window.elementSdk?.config || defaultConfig); }, 30);
}

let EDIT_STATE = { projectId: null, taskId: null };

function openEditor(projectId, taskId) {
  const project = window.DATA.projects.find(p => p.id === projectId);
  if (!project) return;
  const task = project.tasks.find(t => t.id === taskId);
  if (!task) return;
  EDIT_STATE.projectId = projectId;
  EDIT_STATE.taskId = taskId;
  document.getElementById('edit-name').value = task.name;
  document.getElementById('edit-start').value = dateToInput(task.start);
  document.getElementById('edit-end').value = dateToInput(task.end);
  document.getElementById('edit-project-name').textContent = project.name;
  document.getElementById('editor').style.display = 'block';
  document.getElementById('edit-name').focus();
  document.getElementById('edit-name').select();
}

let currentRecord = null;

async function saveData() {
  try {
    const payload = JSON.stringify(window.DATA);
    const timeout = new Promise((_, reject) => setTimeout(() => reject(new Error("timeout")), 2500));
    if (currentRecord && currentRecord.__backendId) {
      currentRecord.timeline_data = payload;
      const updatePromise = window.dataSdk.update(currentRecord);
      await Promise.race([updatePromise, timeout]);
    } else {
      const createPromise = window.dataSdk.create({ timeline_data: payload });
      await Promise.race([createPromise, timeout]);
    }
    return true;
  } catch (err) {
    return false;
  }
}

async function loadExistingData() {
  try {
    let initialized = false;
    const handler = {
      onDataChanged(data) {
        if (!initialized) {
          initialized = true;
          if (data && data.length > 0) {
            const record = data[data.length - 1];
            currentRecord = JSON.parse(JSON.stringify(record));
            try {
              window.DATA = JSON.parse(record.timeline_data);
              showNotification('✓ Timeline loaded from Canva Sheet', 'success');
            } catch (err) {
              window.DATA = JSON.parse(JSON.stringify(defaultData));
            }
          } else {
            currentRecord = null;
            window.DATA = JSON.parse(JSON.stringify(defaultData));
          }
          safeRender(window.elementSdk?.config || defaultConfig);
        }
      }
    };
    const initResult = await window.dataSdk.init(handler);
    if (!initResult.isOk) throw new Error(initResult.error);
  } catch (err) {
    currentRecord = null;
    window.DATA = JSON.parse(JSON.stringify(defaultData));
    safeRender(window.elementSdk?.config || defaultConfig);
  }
}

function enrichProjectColors() {
  window.DATA.projects.forEach(p => {
    if (!p.accentLight) p.accentLight = p.color + "33";
    if (!p.accentDark) p.accentDark = p.color;
  });
}

function computeRows() {
  const rows = [];
  let y = TOP_HEADER + 16;
  const rowGap = window.ROW_GAP || 42;
  const projectSpacing = window.PROJECT_SPACING || 28;
  const HEADER_PADDING = 48;
  window.DATA.projects.forEach((p, pi) => {
    rows.push({ type:'project', name: p.name, color: p.color, accentLight: p.accentLight, accentDark: p.accentDark, y, projectIndex: pi, projectId: p.id });
    y += HEADER_PADDING;
    p.tasks.forEach((t) => {
      rows.push({ type:'task', name: t.name, start: t.start, end: t.end, color: p.color, accentLight: p.accentLight, accentDark: p.accentDark, y, projectIndex: pi, taskId: t.id, projectId: p.id });
      y += ROW_H + (rowGap - 40);
    });
    y += projectSpacing;
  });
  return { rows, totalHeight: y + 40 };
}

function computeDateRange() {
  const allDates = window.DATA.projects.flatMap(p => p.tasks.flatMap(t => [new Date(t.start), new Date(t.end)]));
  if (allDates.length === 0) { return { minDate: new Date(2026, 0, 1), maxDate: new Date(2026, 11, 31) }; }
  const min = new Date(Math.min(...allDates.map(d => d.getTime())));
  const max = new Date(Math.max(...allDates.map(d => d.getTime())));
  const yearStart = new Date(min.getFullYear(), 0, 1);
  const yearEnd = new Date(max.getFullYear(), 11, 31);
  return { minDate: yearStart, maxDate: yearEnd };
}

function getMonths(minDate, maxDate) {
  const months = [];
  let d = new Date(minDate.getFullYear(), minDate.getMonth(), 1);
  while (d <= maxDate) {
    months.push(new Date(d));
    d = new Date(d.getFullYear(), d.getMonth()+1, 1);
  }
  return months;
}

function getWeeks(minDate, maxDate) {
  const weeks = [];
  let d = new Date(minDate);
  d.setDate(d.getDate() - d.getDay() + 1);
  while (d <= maxDate) {
    weeks.push(new Date(d));
    d = new Date(d.getTime() + 7*86400000);
  }
  return weeks;
}

function render(config) {
  if (!window.DATA) window.DATA = JSON.parse(JSON.stringify(defaultData));
  enrichProjectColors();
  const { rows, totalHeight } = computeRows();
  const { minDate, maxDate } = computeDateRange();
  EPOCH = minDate;
  const timelineWidth = getX(maxDate) + 500;
  const today = new Date();
  today.setHours(0,0,0,0);
  let todayX = getX(today);
  let showTodayLine = (today >= minDate && today <= maxDate);
  const months = getMonths(minDate, maxDate);
  const weeks = getWeeks(minDate, maxDate);
  const monthNames = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
  const title = config.dashboard_title || defaultConfig.dashboard_title;
  const t = window.THEMES[window.CURRENT_THEME];
  const bg = t.bg;
  const surface = t.panel;
  const textPrimary = t.textPrimary;
  const textSecondary = t.textSecondary;
  const gridMajor = t.gridMajor;
  const gridMinor = t.gridMinor;
  const todayColor = t.today;
  const todayWidth = t.todayWidth;
  const fontFamily = t.fontPrimary;
  const fontSecondary = t.fontSecondary;
  const baseSize = config.font_size || 14;
  
  // Cute kawaii stickers & sparkles
  const kawaii = {
    stars: ['⭐', '✨', '💫', '🌟'],
    hearts: ['💕', '💖', '💝', '💗'],
    rainbows: ['🌈', '🌸', '🦄', '⚡'],
    clouds: ['☁️', '🌤️', '⛅'],
    glitter: ['✨', '💖', '🌈', '⭐', '🦄'],
    wands: ['🎀', '🪄', '✨', '💫'],
    kittens: ['🐱', '😸', '😻', '🐾']
  };
  
  function getRandomSticker() {
    const allStickers = [...kawaii.stars, ...kawaii.hearts, ...kawaii.rainbows, ...kawaii.clouds, ...kawaii.glitter, ...kawaii.wands, ...kawaii.kittens];
    return allStickers[Math.floor(Math.random() * allStickers.length)];
  }
  
  let glitterBurst = '';
  if (window.CURRENT_THEME === 'luxury') {
    for (let i = 0; i < 35; i++) {
      const x = Math.random() * timelineWidth;
      const y = Math.random() * totalHeight;
      const sticker = getRandomSticker();
      const delay = Math.random() * 2;
      const size = 12 + Math.random() * 16;
      glitterBurst += `<text x="${x}" y="${y}" font-size="${size}" opacity="0.6" style="animation: twinkle 2s ease-in-out ${delay}s infinite; pointer-events: none;">${sticker}</text>`;
    }
  }
  
  let groupBgs = '';
  let currentProject = -1, groupStartY = 0, groupEndY = 0, currentProjectData = null;
  rows.forEach((r) => {
    if (r.type === 'project') {
      if (currentProject >= 0 && currentProjectData) {
        const groupHeight = groupEndY - groupStartY + ROW_H + 48;
        const p = currentProjectData;
        groupBgs += `<rect x="6" y="${groupStartY - 20}" width="${timelineWidth - 12}" height="${groupHeight}" rx="12" fill="${p.accentLight}" opacity="0.2"/>`;
        groupBgs += `<rect x="6" y="${groupStartY - 20}" width="${timelineWidth - 12}" height="${groupHeight}" rx="12" fill="none" stroke="${p.color}" stroke-width="2" stroke-opacity="0.4"/>`;
        groupBgs += `<line x1="0" y1="${groupEndY + 12}" x2="${timelineWidth}" y2="${groupEndY + 12}" stroke="${p.color}" stroke-width="1" stroke-opacity="0.1"/>`;
      }
      currentProject = r.projectIndex;
      currentProjectData = r;
      groupStartY = r.y;
    }
    groupEndY = r.y;
  });
  if (currentProject >= 0 && currentProjectData) {
    const groupHeight = groupEndY - groupStartY + ROW_H + 48;
    const p = currentProjectData;
    groupBgs += `<rect x="6" y="${groupStartY - 20}" width="${timelineWidth - 12}" height="${groupHeight}" rx="12" fill="${p.accentLight}" opacity="0.2"/>`;
    groupBgs += `<rect x="6" y="${groupStartY - 20}" width="${timelineWidth - 12}" height="${groupHeight}" rx="12" fill="none" stroke="${p.color}" stroke-width="2" stroke-opacity="0.4"/>`;
  }
  
  let weekLines = weeks.map(w => `<line x1="${getX(w)}" y1="${TOP_HEADER}" x2="${getX(w)}" y2="${totalHeight}" stroke="${gridMinor}" stroke-width="0.5" opacity="0.4"/>`).join('');
  let monthLines = '', monthLabels = '';
  months.forEach(m => {
    const x = getX(m);
    monthLines += `<line x1="${x}" y1="0" x2="${x}" y2="${totalHeight}" stroke="${gridMajor}" stroke-width="1.5" opacity="0.7"/>`;
    monthLabels += `<text x="${x + 8}" y="24" fill="${textSecondary}" font-size="${baseSize * 0.78}px" font-family="${fontFamily}" font-weight="500" opacity="0.7">${monthNames[m.getMonth()]} ${m.getFullYear()}</text>`;
  });
  
  let todayLine = '';
  if (showTodayLine) {
    todayLine = `<line x1="${todayX}" y1="0" x2="${todayX}" y2="${totalHeight}" stroke="${todayColor}" stroke-width="${todayWidth}" opacity="0.95" class="today-line"/>`;
    for (let i = 0; i < 5; i++) {
      const yPos = TOP_HEADER + (i * (totalHeight - TOP_HEADER) / 5);
      todayLine += `<text x="${todayX - 15 + Math.random() * 30}" y="${yPos}" font-size="14" opacity="0.4" style="pointer-events: none;">✨</text>`;
    }
  }
  
  let bars = '';
  rows.forEach((r, idx) => {
    if (r.type !== 'task') return;
    const x = getX(r.start);
    const w = Math.max(getX(r.end) - x, 6);
    const barY = r.y + 8;
    const actualBarHeight = t.barHeight;
    const colorIdx = r.projectIndex % t.projectColors.length;
    const barColor = t.projectColors[colorIdx];
    const barSticker = kawaii.glitter[r.projectIndex % kawaii.glitter.length];
    
    bars += `<g class="task-bar" data-project="${r.projectId}" data-task="${r.taskId}" style="cursor:pointer;">
      <rect x="${x}" y="${barY + (20 - actualBarHeight)/2}" width="${w}" height="${actualBarHeight}" rx="${t.barRadius}" fill="${barColor.fill}" stroke="${barColor.border}" stroke-width="1" style="transition: all 0.3s ease; filter: ${barColor.shadow ? `drop-shadow(${barColor.shadow})` : 'none'};"/>
      <text x="${x + w/2}" y="${barY + 14}" text-anchor="middle" fill="${textPrimary}" font-size="11" font-family="${fontFamily}" font-weight="500" pointer-events="none" opacity="0.95">${r.name.length > 20 ? r.name.slice(0, 20) + '…' : r.name}</text>
      ${window.CURRENT_THEME === 'luxury' ? `<text x="${x + w - 8}" y="${barY - 2}" font-size="12" opacity="0.6" style="pointer-events: none;">${barSticker}</text>` : ''}
    </g>`;
  });
  
  let sidebarRows = '';
  rows.forEach(r => {
    if (r.type === 'project') {
      sidebarRows += `<div data-project-id="${r.projectId}" style="position:absolute;top:${r.y}px;left:0;right:0;height:${HEADER_H}px;display:flex;align-items:center;gap:12px;cursor:pointer;padding:0 16px;transition:background 0.2s;border-left:3px solid ${r.color};">
        <span style="width:12px;height:12px;border-radius:50%;background:${r.color};box-shadow:0 0 8px ${r.color}88;flex-shrink:0;"></span>
        <span style="font-weight:700;font-size:${baseSize * 0.95}px;color:${r.color};font-family:${fontFamily};white-space:nowrap;overflow:hidden;text-overflow:ellipsis;">${r.name}</span>
      </div>`;
    } else {
      sidebarRows += `<div style="position:absolute;top:${r.y}px;left:0;right:0;height:${ROW_H}px;display:flex;align-items:center;pointer-events:none;padding:0 16px;border-left:3px solid transparent;"><span style="font-size:${baseSize * 0.82}px;color:${textPrimary};opacity:0.65;font-family:${fontFamily};white-space:nowrap;overflow:hidden;text-overflow:ellipsis;">${r.name}</span></div>`;
    }
  });
  
  const app = document.getElementById('app');
  app.innerHTML = `
    <div style="height:44px;background:${bg}ee;backdrop-filter:blur(8px);border-bottom:1px solid ${gridMinor};display:flex;align-items:center;justify-content:space-between;padding:0 16px;flex-shrink:0;z-index:99;">
      <div style="display:flex;align-items:center;gap:10px;"><i data-lucide="gantt-chart" style="width:20px;height:20px;color:${textPrimary};"></i><span style="font-weight:700;font-size:${baseSize * 1.5}px;color:${textPrimary};font-family:${fontFamily};letter-spacing:-0.5px;">${title}</span></div>
      <div style="display:flex;align-items:center;gap:12px;">
        <button id="undo-btn" style="background:${gridMinor};border:none;color:${textPrimary};width:32px;height:32px;border-radius:6px;cursor:pointer;display:flex;align-items:center;justify-content:center;opacity:0.7;"><i data-lucide="undo-2" style="width:16px;height:16px;"></i></button>
        <button id="redo-btn" style="background:${gridMinor};border:none;color:${textPrimary};width:32px;height:32px;border-radius:6px;cursor:pointer;display:flex;align-items:center;justify-content:center;opacity:0.7;"><i data-lucide="redo-2" style="width:16px;height:16px;"></i></button>
        <div style="width:1px;height:20px;background:${gridMinor};opacity:0.3;"></div>
        <div style="display:flex;gap:6px;align-items:center;"><span style="font-size:${baseSize*0.75}px;color:${textSecondary};opacity:0.6;font-family:${fontSecondary};">THEME:</span>
          <div style="display:flex;gap:6px;background:${gridMinor};padding:4px;border-radius:8px;border:1px solid ${gridMajor}33;">
            <button id="theme-exec" data-theme="executive" style="background:${window.CURRENT_THEME==='executive'?gridMajor:'transparent'};border:none;color:${window.CURRENT_THEME==='executive'?'#fff':textSecondary};padding:4px 10px;border-radius:5px;cursor:pointer;font-family:${fontFamily};font-size:${baseSize*0.7}px;font-weight:600;">EXECUTIVE</button>
            <button id="theme-glass" data-theme="glass" style="background:${window.CURRENT_THEME==='glass'?gridMajor:'transparent'};border:none;color:${window.CURRENT_THEME==='glass'?'#fff':textSecondary};padding:4px 10px;border-radius:5px;cursor:pointer;font-family:${fontFamily};font-size:${baseSize*0.7}px;font-weight:600;">GLASS</button>
            <button id="theme-blue" data-theme="terminal" style="background:${window.CURRENT_THEME==='terminal'?gridMajor:'transparent'};border:none;color:${window.CURRENT_THEME==='terminal'?'#fff':textSecondary};padding:4px 10px;border-radius:5px;cursor:pointer;font-family:${fontFamily};font-size:${baseSize*0.7}px;font-weight:600;">TERMINAL</button>
            <button id="theme-luxury" data-theme="luxury" style="background:${window.CURRENT_THEME==='luxury'?gridMajor:'transparent'};border:none;color:${window.CURRENT_THEME==='luxury'?'#fff':textSecondary};padding:4px 10px;border-radius:5px;cursor:pointer;font-family:${fontFamily};font-size:${baseSize*0.7}px;font-weight:600;">KAWAII ✨</button>
          </div>
        </div>
        <button id="add-project-btn" style="background:#10b981;border:none;color:#fff;padding:4px 12px;border-radius:6px;cursor:pointer;font-size:${baseSize*0.75}px;font-weight:700;font-family:${fontSecondary};"><i data-lucide="plus" style="width:14px;height:14px;display:inline;margin-right:4px;"></i>ADD</button>
        <button id="import-btn" style="background:${gridMinor};border:none;color:${textPrimary};padding:4px 12px;border-radius:6px;cursor:pointer;font-size:${baseSize*0.75}px;opacity:0.7;font-family:${fontSecondary};"><i data-lucide="upload" style="width:14px;height:14px;display:inline;margin-right:4px;"></i>IMPORT</button>
        <button id="export-btn" style="background:${gridMinor};border:none;color:${textPrimary};padding:4px 12px;border-radius:6px;cursor:pointer;font-size:${baseSize*0.75}px;opacity:0.7;font-family:${fontSecondary};"><i data-lucide="download" style="width:14px;height:14px;display:inline;margin-right:4px;"></i>JSON</button>
        <button id="export-svg-btn" style="background:${gridMinor};border:none;color:${textPrimary};padding:4px 12px;border-radius:6px;cursor:pointer;font-size:${baseSize*0.75}px;opacity:0.7;font-family:${fontSecondary};"><i data-lucide="file-image" style="width:14px;height:14px;display:inline;margin-right:4px;"></i>SVG</button>
        <button id="export-image-btn" style="background:${gridMinor};border:none;color:${textPrimary};padding:4px 12px;border-radius:6px;cursor:pointer;font-size:${baseSize*0.75}px;opacity:0.7;font-family:${fontSecondary};"><i data-lucide="image" style="width:14px;height:14px;display:inline;margin-right:4px;"></i>PNG</button>
        <button id="save-btn" style="background:${textPrimary};border:none;color:${bg};padding:4px 12px;border-radius:6px;cursor:pointer;font-size:${baseSize*0.75}px;font-weight:700;font-family:${fontSecondary};"><i data-lucide="save" style="width:14px;height:14px;display:inline;margin-right:4px;"></i>SAVE</button>
      </div>
    </div>
    <input type="file" id="file-input" style="display:none;" accept=".json"/>
    <div id="editor" style="position:fixed;top:50%;left:50%;transform:translate(-50%,-50%);background:#111827;border:1px solid #2a3a4e;border-radius:12px;padding:24px;min-width:400px;box-shadow:0 20px 60px rgba(0,0,0,0.6);z-index:10000;display:none;">
      <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:16px;">
        <h2 style="margin:0;color:#c8d6e5;font-size:18px;font-weight:600;">Edit Task: <span id="edit-project-name"></span></h2>
        <button id="edit-close" style="background:none;border:none;color:#a0aec0;cursor:pointer;font-size:20px;padding:0;width:24px;height:24px;display:flex;align-items:center;justify-content:center;">✕</button>
      </div>
      <div style="display:flex;flex-direction:column;gap:12px;margin-bottom:20px;">
        <div><label style="display:block;color:#a0aec0;font-size:12px;margin-bottom:6px;">Task Name</label><input id="edit-name" type="text" style="width:100%;padding:8px 12px;background:#0a0e17;border:1px solid #2a3a4e;border-radius:6px;color:#c8d6e5;font-size:14px;box-sizing:border-box;"></div>
        <div><label style="display:block;color:#a0aec0;font-size:12px;margin-bottom:6px;">Start Date (MM/DD/YYYY)</label><input id="edit-start" type="text" style="width:100%;padding:8px 12px;background:#0a0e17;border:1px solid #2a3a4e;border-radius:6px;color:#c8d6e5;font-size:14px;box-sizing:border-box;"></div>
        <div><label style="display:block;color:#a0aec0;font-size:12px;margin-bottom:6px;">End Date (MM/DD/YYYY)</label><input id="edit-end" type="text" style="width:100%;padding:8px 12px;background:#0a0e17;border:1px solid #2a3a4e;border-radius:6px;color:#c8d6e5;font-size:14px;box-sizing:border-box;"></div>
      </div>
      <div style="display:flex;gap:8px;justify-content:flex-end;">
        <button id="edit-delete" style="background:#ef4444;border:none;color:#fff;padding:8px 16px;border-radius:6px;cursor:pointer;font-weight:600;">Delete</button>
        <button id="edit-cancel" style="background:#1e2a3a;border:1px solid #2a3a4e;color:#c8d6e5;padding:8px 16px;border-radius:6px;cursor:pointer;">Cancel</button>
        <button id="edit-save" style="background:#10b981;border:none;color:#fff;padding:8px 16px;border-radius:6px;cursor:pointer;font-weight:600;">Save</button>
      </div>
    </div>
    <div id="editor-backdrop" style="position:fixed;top:0;left:0;right:0;bottom:0;background:rgba(0,0,0,0.5);z-index:9999;display:none;" onclick="closeEditor()"></div>
    <div id="creator-badge" style="position:fixed;bottom:16px;left:16px;padding:8px 12px;border-radius:8px;cursor:pointer;font-size:11px;font-weight:600;opacity:0.85;transition:all 0.3s;z-index:100;"></div>
    <div class="viewport" style="height:calc(100% - 44px);">
      <div class="sidebar" style="width:${SIDEBAR_W}px;background:${bg};"><div style="position:relative;height:${totalHeight}px;">${sidebarRows}</div></div>
      <div class="canvas" style="background:${bg};"><svg width="${timelineWidth}" height="${totalHeight}" style="display:block;">${groupBgs}${weekLines}${monthLines}${todayLine}${monthLabels}${bars}${glitterBurst}</svg></div>
    </div>
  `;
  
  lucide.createIcons();
  const canvas = document.querySelector('.canvas');
  const sidebar = document.querySelector('.sidebar');
  if (canvas && sidebar) {
    canvas.addEventListener('scroll', () => { sidebar.scrollTop = canvas.scrollTop; });
    setTimeout(() => { canvas.scrollLeft = 0; if (showTodayLine) canvas.scrollLeft = Math.max(0, todayX - 400); }, 0);
  }
  
  document.getElementById('undo-btn')?.addEventListener('click', undo);
  document.getElementById('redo-btn')?.addEventListener('click', redo);
  document.getElementById('add-project-btn')?.addEventListener('click', () => {
    const colors = ['#06b6d4', '#a78bfa', '#f59e0b', '#ef4444', '#10b981', '#ec4899', '#8b5cf6', '#f97316'];
    window.DATA.projects.push({ id: `p_${Date.now()}`, name: 'New Project', color: colors[Math.floor(Math.random() * colors.length)], tasks: [] });
    saveToHistory();
    safeRender(window.elementSdk?.config || defaultConfig);
  });
  document.getElementById('import-btn')?.addEventListener('click', () => document.getElementById('file-input').click());
  setTimeout(() => {
    const exportBtn = document.getElementById('export-btn');
    if (exportBtn) {
      exportBtn.onclick = function(e) {
        e.preventDefault();
        e.stopPropagation();
        try {
          const jsonText = JSON.stringify(window.DATA, null, 2);
          const blob = new Blob([jsonText], { type: 'application/json;charset=utf-8' });
          const link = document.createElement('a');
          link.href = URL.createObjectURL(blob);
          link.download = 'timeline.json';
          document.body.appendChild(link);
          link.click();
          document.body.removeChild(link);
          setTimeout(() => URL.revokeObjectURL(link.href), 500);
          showNotification('✓ Timeline downloaded as JSON', 'success');
        } catch (err) {
          showError('JSON export: ' + err.message);
        }
      };
    }
    
    const exportSvgBtn = document.getElementById('export-svg-btn');
    if (exportSvgBtn) {
      exportSvgBtn.onclick = function(e) {
        e.preventDefault();
        e.stopPropagation();
        try {
          const svgElement = document.querySelector('svg');
          if (!svgElement) { showError('Timeline not ready'); return; }
          const svgString = new XMLSerializer().serializeToString(svgElement);
          const blob = new Blob([svgString], { type: 'image/svg+xml;charset=utf-8' });
          const link = document.createElement('a');
          link.href = URL.createObjectURL(blob);
          link.download = 'timeline.svg';
          document.body.appendChild(link);
          link.click();
          document.body.removeChild(link);
          setTimeout(() => URL.revokeObjectURL(link.href), 500);
          showNotification('✓ Timeline downloaded as SVG', 'success');
        } catch (err) {
          showError('SVG export: ' + err.message);
        }
      };
    }
    
    const exportImageBtn = document.getElementById('export-image-btn');
    if (exportImageBtn) {
      exportImageBtn.onclick = async function(e) {
        e.preventDefault();
        e.stopPropagation();
        const notif = showNotification('Generating PNG...', 'loading');
        
        try {
          const svgElement = document.querySelector('svg');
          if (!svgElement) throw new Error('SVG element not found');
          
          const width = Math.max(1, parseInt(svgElement.getAttribute('width')) || 1200);
          const height = Math.max(1, parseInt(svgElement.getAttribute('height')) || 800);
          
          const svgString = new XMLSerializer().serializeToString(svgElement);
          const svg = new Blob([svgString], { type: 'image/svg+xml' });
          const url = URL.createObjectURL(svg);
          
          const img = new Image();
          img.onload = () => {
            try {
              const canvas = document.createElement('canvas');
              canvas.width = width;
              canvas.height = height;
              const ctx = canvas.getContext('2d');
              
              const t = window.THEMES[window.CURRENT_THEME];
              const bgColor = (t.bg && typeof t.bg === 'string' && t.bg.includes('gradient')) ? '#0a0e17' : (t.bg || '#0a0e17');
              ctx.fillStyle = bgColor;
              ctx.fillRect(0, 0, width, height);
              ctx.drawImage(img, 0, 0);
              
              canvas.toBlob((blob) => {
                URL.revokeObjectURL(url);
                if (blob) {
                  const link = document.createElement('a');
                  link.href = URL.createObjectURL(blob);
                  link.download = 'timeline.png';
                  document.body.appendChild(link);
                  link.click();
                  document.body.removeChild(link);
                  URL.revokeObjectURL(link.href);
                  notif.remove();
                  showNotification('✓ Timeline exported as PNG', 'success');
                } else {
                  throw new Error('Blob creation failed');
                }
              });
            } catch (err) {
              URL.revokeObjectURL(url);
              notif.remove();
              showError('PNG render: ' + err.message);
            }
          };
          
          img.onerror = () => {
            URL.revokeObjectURL(url);
            notif.remove();
            showError('Failed to load SVG image');
          };
          
          img.src = url;
        } catch (err) {
          notif.remove();
          showError('PNG export: ' + err.message);
        }
      };
    }
  }, 50);
  document.getElementById('save-btn')?.addEventListener('click', async (e) => { e.preventDefault(); const result = await saveData(); if (result) render(window.elementSdk?.config || defaultConfig); });
  ['executive', 'glass', 'terminal', 'luxury'].forEach(theme => {
    const btnId = theme === 'executive' ? 'theme-exec' : theme === 'glass' ? 'theme-glass' : theme === 'terminal' ? 'theme-blue' : 'theme-luxury';
    document.getElementById(btnId)?.addEventListener('click', () => { window.CURRENT_THEME = theme; applyTheme(); safeRender(window.elementSdk?.config || defaultConfig); });
  });
  document.getElementById('file-input')?.addEventListener('change', (e) => {
    const file = e.target.files?.[0];
    if (!file) return;
    const reader = new FileReader();
    reader.onload = (ev) => {
      try { const text = ev.target?.result; if (!text) return; importJSON(JSON.parse(text)); } catch (err) { showError("Failed to parse JSON"); }
      e.target.value = "";
    };
    reader.readAsText(file);
  });
  
  document.querySelectorAll('.task-bar').forEach(el => {
    el.onclick = () => openEditor(el.dataset.project, el.dataset.task);
  });
  
  document.querySelectorAll('[data-project-id]').forEach(el => {
    el.onmouseenter = () => { el.style.background = 'rgba(255, 255, 255, 0.08)'; };
    el.onmouseleave = () => { el.style.background = ''; };
    el.onclick = () => {
      const projectId = el.dataset.projectId;
      const project = window.DATA.projects.find(p => p.id === projectId);
      if (project) showAddTaskModal(project, () => { saveToHistory(); safeRender(window.elementSdk?.config || defaultConfig); saveData(); });
    };
  });
}

function showAddTaskModal(project, onSave) {
  const modal = document.createElement('div');
  modal.style.cssText = `position: fixed; top: 50%; left: 50%; transform: translate(-50%, -50%); background: #111827; border: 1px solid #2a3a4e; border-radius: 12px; padding: 24px; min-width: 400px; box-shadow: 0 20px 60px rgba(0,0,0,0.6); z-index: 10000;`;
  modal.innerHTML = `<h2 style="margin: 0 0 16px 0; color: #c8d6e5; font-size: 18px; font-weight: 600;">Add Task to ${project.name}</h2>
    <div style="display: flex; flex-direction: column; gap: 12px; margin-bottom: 20px;">
      <div><label style="display: block; color: #a0aec0; font-size: 12px; margin-bottom: 6px;">Task Name</label><input id="add-name" type="text" placeholder="Enter task name" style="width: 100%; padding: 8px 12px; background: #0a0e17; border: 1px solid #2a3a4e; border-radius: 6px; color: #c8d6e5; font-size: 14px; box-sizing: border-box;"></div>
      <div><label style="display: block; color: #a0aec0; font-size: 12px; margin-bottom: 6px;">Start Date (MM/DD/YYYY)</label><input id="add-start" type="text" placeholder="01/15/2026" style="width: 100%; padding: 8px 12px; background: #0a0e17; border: 1px solid #2a3a4e; border-radius: 6px; color: #c8d6e5; font-size: 14px; box-sizing: border-box;"></div>
      <div><label style="display: block; color: #a0aec0; font-size: 12px; margin-bottom: 6px;">End Date (MM/DD/YYYY)</label><input id="add-end" type="text" placeholder="02/15/2026" style="width: 100%; padding: 8px 12px; background: #0a0e17; border: 1px solid #2a3a4e; border-radius: 6px; color: #c8d6e5; font-size: 14px; box-sizing: border-box;"></div>
    </div>
    <div style="display: flex; gap: 8px; justify-content: flex-end;"><button id="modal-cancel-add" style="background: #1e2a3a; border: 1px solid #2a3a4e; color: #c8d6e5; padding: 8px 16px; border-radius: 6px; cursor: pointer;">Cancel</button><button id="modal-save-add" style="background: #10b981; border: none; color: #fff; padding: 8px 16px; border-radius: 6px; cursor: pointer; font-weight: 600;">Add Task</button></div>`;
  
  const backdrop = document.createElement('div');
  backdrop.style.cssText = `position: fixed; top: 0; left: 0; right: 0; bottom: 0; background: rgba(0,0,0,0.5); z-index: 9999;`;
  backdrop.appendChild(modal);
  document.body.appendChild(backdrop);
  
  const nameInput = document.getElementById('add-name');
  const startInput = document.getElementById('add-start');
  const endInput = document.getElementById('add-end');
  const closeModal = () => backdrop.remove();
  
  document.getElementById('modal-cancel-add').onclick = closeModal;
  document.getElementById('modal-save-add').onclick = () => {
    const newName = nameInput.value.trim();
    const newStart = inputToDate(startInput.value.trim());
    const newEnd = inputToDate(endInput.value.trim());
    if (!newName || !newStart || !newEnd) { showError('All fields required'); return; }
    project.tasks.push({ id: `t_${Date.now()}`, name: newName, start: newStart, end: newEnd });
    closeModal();
    onSave();
  };
  
  nameInput.onkeydown = (e) => { if (e.key === 'Enter') document.getElementById('modal-save-add').click(); };
  startInput.onkeydown = (e) => { if (e.key === 'Enter') document.getElementById('modal-save-add').click(); };
  endInput.onkeydown = (e) => { if (e.key === 'Enter') document.getElementById('modal-save-add').click(); };
  nameInput.focus();
}

function closeEditor() {
  document.getElementById('editor').style.display = "none";
  EDIT_STATE.projectId = null;
  EDIT_STATE.taskId = null;
}

async function initializeApp() {
  applyTheme();
  await loadExistingData();

  const badgePhrases = [
    "✦ built this instead of going to therapy",
    "✦ emotionally stable? no. organized? yes.",
    "✦ project managing my life in real time",
    "✦ powered by anxiety & iced coffee",
    "✦ if it's color coded it's under control",
    "✦ this was a cry for structure",
    "✦ don't touch anything it's finally working",
    "✦ i made this so i don't spiral"
  ];

  function rotateBadge() {
    const badge = document.getElementById('creator-badge');
    if (!badge) return;
    const i = Math.floor(Math.random() * badgePhrases.length);
    badge.innerText = badgePhrases[i];
    styleBadge();
  }

  const badge = document.getElementById('creator-badge');
  if (badge) {
    rotateBadge();
    setInterval(rotateBadge, 8000);

    badge.onmouseenter = () => {
      badge.style.transform = "scale(1.05)";
      badge.style.opacity = "1";
    };
    badge.onmouseleave = () => {
      badge.style.transform = "none";
      badge.style.opacity = "0.85";
    };
    badge.onclick = () => {
      showNotification("ok but this is actually impressive", "info");
    };
    badge.ondblclick = () => {
      document.body.classList.toggle("pro-mode");
      showNotification(
        document.body.classList.contains("pro-mode") ? "Pro mode enabled ✦" : "Pro mode disabled",
        "info"
      );
    };
  }

  document.getElementById('edit-save').onclick = () => {
    const name = document.getElementById('edit-name').value.trim();
    const start = document.getElementById('edit-start').value.trim();
    const end = document.getElementById('edit-end').value.trim();
    if (!name || !start || !end) { showError('All fields required'); return; }
    const startDate = inputToDate(start);
    const endDate = inputToDate(end);
    if (!startDate || !endDate) { showError('Invalid date format — use MM/DD/YYYY'); return; }
    const project = window.DATA.projects.find(p => p.id === EDIT_STATE.projectId);
    if (!project) { showError('Project not found'); return; }
    const task = project.tasks.find(t => t.id === EDIT_STATE.taskId);
    if (!task) { showError('Task not found'); return; }
    task.name = name;
    task.start = startDate;
    task.end = endDate;
    saveToHistory();
    safeRender(window.elementSdk?.config || defaultConfig);
    saveData();
    closeEditor();
    showNotification('✓ Task updated', 'success');
  };

  document.getElementById('edit-delete').onclick = () => {
    const project = window.DATA.projects.find(p => p.id === EDIT_STATE.projectId);
    if (!project) return;
    const taskIndex = project.tasks.findIndex(t => t.id === EDIT_STATE.taskId);
    if (taskIndex === -1) return;
    project.tasks.splice(taskIndex, 1);
    saveToHistory();
    safeRender(window.elementSdk?.config || defaultConfig);
    saveData();
    closeEditor();
    showNotification('✓ Task deleted', 'success');
  };

  document.getElementById('edit-cancel').onclick = closeEditor;
  document.getElementById('edit-close').onclick = closeEditor;
}

if (window.elementSdk) {
  window.elementSdk.init({
    defaultConfig,
    onConfigChange: (config) => { if (window.DATA) safeRender(config); },
    mapToCapabilities: (config) => ({
      recolorables: [
        { get: () => config.background_color || defaultConfig.background_color, set: (v) => { config.background_color = v; window.elementSdk.setConfig({ background_color: v }); }},
        { get: () => config.surface_color || defaultConfig.surface_color, set: (v) => { config.surface_color = v; window.elementSdk.setConfig({ surface_color: v }); }},
        { get: () => config.text_color || defaultConfig.text_color, set: (v) => { config.text_color = v; window.elementSdk.setConfig({ text_color: v }); }},
        { get: () => config.primary_action || defaultConfig.primary_action, set: (v) => { config.primary_action = v; window.elementSdk.setConfig({ primary_action: v }); }},
        { get: () => config.secondary_action || defaultConfig.secondary_action, set: (v) => { config.secondary_action = v; window.elementSdk.setConfig({ secondary_action: v }); }},
      ],
      borderables: [],
      fontEditable: { get: () => config.font_family || 'Syne', set: (v) => { config.font_family = v; window.elementSdk.setConfig({ font_family: v }); }},
      fontSizeable: { get: () => config.font_size || 14, set: (v) => { config.font_size = v; window.elementSdk.setConfig({ font_size: v }); }}
    }),
    mapToEditPanelValues: (config) => new Map([['dashboard_title', config.dashboard_title || defaultConfig.dashboard_title]])
  });
}

window.DATA = JSON.parse(JSON.stringify(defaultData));
render(window.elementSdk?.config || defaultConfig);
initializeApp();

window.addEventListener('wheel', (e) => {
  if (!(e.ctrlKey || e.metaKey)) return;
  e.preventDefault();
  const oldZoom = zoomLevel;
  zoomLevel = Math.max(0.5, Math.min(3.0, zoomLevel + (e.deltaY > 0 ? -0.1 : 0.1)));
  if (zoomLevel !== oldZoom) render(window.elementSdk?.config || defaultConfig);
}, { passive: false });
  </script>
 <script>(function(){function c(){var b=a.contentDocument||a.contentWindow.document;if(b){var d=b.createElement('script');d.innerHTML="window.__CF$cv$params={r:'9e959e2786c7469c',t:'MTc3NTY5Njg3Ny4wMDAwMDA='};var a=document.createElement('script');a.nonce='';a.src='/cdn-cgi/challenge-platform/scripts/jsd/main.js';document.getElementsByTagName('head')[0].appendChild(a);";b.getElementsByTagName('head')[0].appendChild(d)}}if(document.body){var a=document.createElement('iframe');a.height=1;a.width=1;a.style.position='absolute';a.style.top=0;a.style.left=0;a.style.border='none';a.style.visibility='hidden';document.body.appendChild(a);if('loading'!==document.readyState)c();else if(window.addEventListener)document.addEventListener('DOMContentLoaded',c);else{var e=document.onreadystatechange||function(){};document.onreadystatechange=function(b){e(b);'loading'!==document.readyState&&(document.onreadystatechange=e,c())}}}})();</script></body>
</html>
