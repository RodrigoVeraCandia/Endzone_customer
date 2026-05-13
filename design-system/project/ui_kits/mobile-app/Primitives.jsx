// Endzone Mobile UI Kit — Shared Styles & Primitives
// Export to window for cross-script access

const EZ = {
  primary: '#1E4A8A', brand: '#123368', dark: '#0F1D3A', mid: '#274381',
  sky: '#DDE8FF', secondary: '#1B9AAA', orange: '#E58A3B', red: '#BA1A1A',
  green: '#2E7D32', greenActive: '#1E9A68', bg: '#F7F8FC', surface: '#ECEEF4',
  surfaceHigh: '#E1E3EA', outline: '#C4C6D0', grey: '#6C7280',
  greyLight: '#98A1B4', greyDesc: '#5D6371', label: '#5A5F70',
  black: '#0F1115', white: '#FFFFFF',
  gradient: 'linear-gradient(to bottom, #0F1D3A, #123368, #274381)',
  gradientH: 'linear-gradient(to right, #0F1D3A, #123368)',
};

// ── AppBar ──────────────────────────────────────────────────
function AppBar({ title, logoSrc, onMenuClick, onBack, onStoreClick, storeLabel, storeBg, storeBorder }) {
  return (
    <div style={{
      background: EZ.gradient,
      height: 56,
      display: 'flex', alignItems: 'center',
      padding: '0 12px', gap: 8,
      position: 'sticky', top: 0, zIndex: 100,
      flexShrink: 0,
    }}>
      <button onClick={onBack || onMenuClick} style={{
        background: 'none', border: 'none', color: EZ.white,
        cursor: 'pointer', padding: 6, borderRadius: 8,
        display: 'flex', alignItems: 'center', justifyContent: 'center',
      }}>
        {onBack
          ? <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="white" strokeWidth="2.5"><polyline points="15 18 9 12 15 6"/></svg>
          : <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="white" strokeWidth="2.5"><line x1="3" y1="6" x2="21" y2="6"/><line x1="3" y1="12" x2="21" y2="12"/><line x1="3" y1="18" x2="21" y2="18"/></svg>
        }
      </button>
      <div style={{ flex: 1, display: 'flex', alignItems: 'center', overflow: 'hidden' }}>
        {logoSrc
          ? <img src={logoSrc} style={{ height: 27, maxHeight: 27, width: 'auto', maxWidth: 140, objectFit: 'contain', display: 'block' }} />
          : <span style={{ color: EZ.white, fontSize: 18, fontWeight: 600, fontFamily: 'Poppins' }}>{title}</span>
        }
      </div>
      {storeLabel && (
        <button onClick={onStoreClick} style={{
          border: `1.5px solid ${storeBorder || EZ.sky}`,
          borderRadius: '50%', width: 38, height: 38,
          background: storeBg || 'transparent',
          color: storeBorder || EZ.sky,
          fontWeight: 700, fontSize: 13, cursor: 'pointer',
          display: 'flex', alignItems: 'center', justifyContent: 'center',
          fontFamily: 'Poppins',
        }}>{storeLabel}</button>
      )}
    </div>
  );
}

// ── PrimaryButton ───────────────────────────────────────────
function PrimaryButton({ label, onClick, outlined, danger, disabled, icon, fullWidth }) {
  const base = {
    height: 48, borderRadius: 16, fontFamily: 'Poppins', fontSize: 14,
    fontWeight: 600, cursor: disabled ? 'not-allowed' : 'pointer',
    display: 'inline-flex', alignItems: 'center', justifyContent: 'center',
    gap: 8, padding: '0 20px', border: 'none', transition: 'opacity .15s',
    width: fullWidth ? '100%' : undefined,
  };
  let style;
  if (disabled) {
    style = { ...base, background: '#E1E3EA', color: 'rgba(15,17,21,0.38)' };
  } else if (outlined) {
    style = { ...base, background: 'transparent', border: `1.5px solid ${EZ.primary}`, color: EZ.primary };
  } else if (danger) {
    style = { ...base, background: 'transparent', border: `1.5px solid ${EZ.red}`, color: EZ.red };
  } else {
    style = { ...base, background: EZ.gradientH, color: EZ.white };
  }
  return (
    <button style={style} onClick={disabled ? undefined : onClick}>
      {icon && <span style={{ fontSize: 16 }}>{icon}</span>}
      {label}
    </button>
  );
}

// ── Chip ────────────────────────────────────────────────────
function Chip({ label, selected, color, bg }) {
  const c = color || (selected ? EZ.primary : EZ.grey);
  const b = bg || (selected ? EZ.sky : EZ.surfaceHigh);
  return (
    <span style={{
      display: 'inline-flex', alignItems: 'center', padding: '5px 12px',
      borderRadius: 28, border: `1.5px solid ${c}`, background: b,
      color: c, fontSize: 12, fontWeight: 600, fontFamily: 'Poppins',
    }}>{label}</span>
  );
}

// ── StatusBadge ─────────────────────────────────────────────
function StatusBadge({ type, label }) {
  const colors = {
    overdue: EZ.orange, unfulfilled: EZ.primary,
    success: EZ.greenActive, error: EZ.red, info: EZ.secondary,
  };
  const svgIcons = {
    overdue: <svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>,
    unfulfilled: <svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>,
    success: <svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5"><polyline points="20 6 9 17 4 12"/></svg>,
    error: <svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5"><line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/></svg>,
    info: <svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>,
  };
  const c = colors[type] || EZ.grey;
  return (
    <span style={{
      display: 'inline-flex', alignItems: 'center', gap: 4,
      padding: '3px 8px', borderRadius: EZ.badgeR || 6,
      border: `1.5px solid ${c}`, color: c,
      fontSize: 11, fontWeight: 600, fontFamily: 'Poppins',
    }}>
      {svgIcons[type]} {label}
    </span>
  );
}

// ── TextField ───────────────────────────────────────────────
function TextField({ label, value, onChange, placeholder, helperText, error, type }) {
  const [focused, setFocused] = React.useState(false);
  const borderColor = error ? EZ.red : focused ? EZ.primary : EZ.outline;
  const borderWidth = (focused || error) ? 2 : 1.5;
  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 4 }}>
      {label && <label style={{ fontFamily: 'Poppins', fontSize: 12, fontWeight: 500, color: EZ.label }}>{label}</label>}
      <input
        type={type || 'text'}
        value={value}
        onChange={e => onChange && onChange(e.target.value)}
        placeholder={placeholder}
        onFocus={() => setFocused(true)}
        onBlur={() => setFocused(false)}
        style={{
          background: '#FFFFFF', border: `${borderWidth}px solid ${borderColor}`,
          borderRadius: 16, padding: '14px 16px', fontFamily: 'Poppins',
          fontSize: 14, color: EZ.black, outline: 'none',
        }}
      />
      {helperText && (
        <span style={{ fontFamily: 'Poppins', fontSize: 11, color: error ? EZ.red : EZ.primary, paddingLeft: 4 }}>
          {helperText}
        </span>
      )}
    </div>
  );
}

// ── ListTile ─────────────────────────────────────────────────
function ListTile({ icon, title, subtitle, trailing, onClick, danger }) {
  return (
    <div onClick={onClick} style={{
      display: 'flex', alignItems: 'center', gap: 16,
      padding: '12px 16px', cursor: onClick ? 'pointer' : 'default',
      borderRadius: 16,
    }}>
      {icon && <span style={{ color: danger ? EZ.red : EZ.black, display: 'flex', flexShrink: 0 }}>{icon}</span>}
      <div style={{ flex: 1, minWidth: 0 }}>
        <div style={{ fontFamily: 'Poppins', fontSize: 14, fontWeight: 600, color: danger ? EZ.red : EZ.black }}>{title}</div>
        {subtitle && <div style={{ fontFamily: 'Poppins', fontSize: 12, color: EZ.greyDesc, marginTop: 1 }}>{subtitle}</div>}
      </div>
      {trailing && <span style={{ color: EZ.greyLight, flexShrink: 0 }}>{trailing}</span>}
    </div>
  );
}

// ── Divider ──────────────────────────────────────────────────
function Divider() {
  return <div style={{ height: 1, background: 'rgba(196,198,208,0.4)', marginLeft: 16 }}></div>;
}

// ── EmptyState ───────────────────────────────────────────────
function EmptyState({ message, iconSrc }) {
  return (
    <div style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', justifyContent: 'center', padding: '40px 20px', gap: 16 }}>
      {iconSrc
        ? <img src={iconSrc} style={{ width: 80, opacity: 0.7 }} />
        : <div style={{ width: 64, height: 64, borderRadius: '50%', background: EZ.surfaceHigh, display: 'flex', alignItems: 'center', justifyContent: 'center' }}>
            <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke={EZ.grey} strokeWidth="1.5"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/><polyline points="3.27 6.96 12 12.01 20.73 6.96"/><line x1="12" y1="22.08" x2="12" y2="12"/></svg>
          </div>
      }
      <div style={{ fontFamily: 'Poppins', fontSize: 14, color: EZ.greyDesc, textAlign: 'center' }}>{message}</div>
    </div>
  );
}

// ── LoadingOverlay ───────────────────────────────────────────
function LoadingOverlay() {
  return (
    <div style={{
      position: 'absolute', inset: 0, background: 'rgba(15,17,21,0.5)',
      display: 'flex', alignItems: 'center', justifyContent: 'center',
      borderRadius: 24, zIndex: 50,
    }}>
      <div style={{
        width: 48, height: 48, border: `4px solid ${EZ.sky}`,
        borderTopColor: EZ.primary, borderRadius: '50%',
        animation: 'ez-spin 0.8s linear infinite',
      }}></div>
    </div>
  );
}

Object.assign(window, { EZ, AppBar, PrimaryButton, Chip, StatusBadge, TextField, ListTile, Divider, EmptyState, LoadingOverlay });
