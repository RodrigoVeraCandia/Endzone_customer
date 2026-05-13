
// Endzone Design System — Shared CSS variables & font loader
// Inject this into any HTML file that imports this component

const ENZ_CSS = `
@font-face { font-family:'Poppins'; src:url('../../fonts/Poppins-Regular.ttf') format('truetype'); font-weight:400; }
@font-face { font-family:'Poppins'; src:url('../../fonts/Poppins-Medium.ttf') format('truetype'); font-weight:500; }
@font-face { font-family:'Poppins'; src:url('../../fonts/Poppins-SemiBold.ttf') format('truetype'); font-weight:600; }
@font-face { font-family:'Poppins'; src:url('../../fonts/Poppins-Bold.ttf') format('truetype'); font-weight:700; }

:root {
  --ez-primary: #1E4A8A;
  --ez-brand: #123368;
  --ez-dark: #0F1D3A;
  --ez-mid: #274381;
  --ez-sky: #DDE8FF;
  --ez-secondary: #1B9AAA;
  --ez-tertiary: #7C3AED;
  --ez-orange: #E58A3B;
  --ez-red: #BA1A1A;
  --ez-green: #2E7D32;
  --ez-green-active: #1E9A68;
  --ez-bg: #F7F8FC;
  --ez-surface: #ECEEF4;
  --ez-surface-high: #E1E3EA;
  --ez-outline: #C4C6D0;
  --ez-grey: #6C7280;
  --ez-grey-light: #98A1B4;
  --ez-grey-desc: #5D6371;
  --ez-label: #5A5F70;
  --ez-black: #0F1115;
  --ez-white: #FFFFFF;
  --ez-gradient: linear-gradient(to bottom, #0F1D3A, #123368, #274381);
  --ez-gradient-h: linear-gradient(to right, #0F1D3A, #123368);
  --ez-r-badge: 6px;
  --ez-r-default: 16px;
  --ez-r-large: 24px;
  --ez-r-chip: 28px;
  --ez-shadow-1: 0 1px 2px rgba(0,0,0,0.08), 0 1px 3px rgba(0,0,0,0.06);
  --ez-shadow-2: 0 2px 6px rgba(0,0,0,0.10), 0 1px 3px rgba(0,0,0,0.08);
  --ez-shadow-3: 0 4px 12px rgba(0,0,0,0.12), 0 2px 4px rgba(0,0,0,0.08);
  --ez-font-display: 'Poppins', sans-serif;
  --ez-font-body: 'Poppins', sans-serif;
}

* { box-sizing: border-box; }
body { font-family: var(--ez-font-body); background: var(--ez-bg); margin: 0; }
`;

// Inject styles if not already present
if (!document.getElementById('enz-shared-css')) {
  const style = document.createElement('style');
  style.id = 'enz-shared-css';
  style.textContent = ENZ_CSS;
  document.head.appendChild(style);
}
