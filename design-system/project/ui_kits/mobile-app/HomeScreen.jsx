// Endzone — Drawer + Home Screen

const HOME_ACTIVITIES = [
  { id: 1, icon: '../../assets/new-icons/parcel-management-full-branded.png', name: 'Parcel Mgmt', pageId: 50 },
  { id: 2, icon: '../../assets/new-icons/collect-full-branded.png', name: 'Collect', pageId: 104 },
  { id: 3, icon: '../../assets/new-icons/external_load_v3-branded.png', name: 'Ext. Load', pageId: 4 },
  { id: 4, icon: '../../assets/new-icons/return-full-branded.png', name: 'Return', pageId: 0 },
  { id: 5, icon: '../../assets/new-icons/inspection-full-branded.png', name: 'Inspection', pageId: 0 },
  { id: 6, icon: '../../assets/new-icons/inventory-full-branded.png', name: 'Inventory', pageId: 0 },
  { id: 7, icon: '../../assets/new-icons/insights-branded.png', name: 'Insights', pageId: 0 },
  { id: 8, icon: '../../assets/new-icons/scan_tracking-branded.png', name: 'Scan Track', pageId: 0 },
  { id: 9, icon: '../../assets/new-icons/parcel-loadlist-full-branded.png', name: 'Load List', pageId: 0 },
];

function DrawerMenu({ open, onClose, onNavigate, username, accountName, server }) {
  return (
    <>
      {/* Backdrop con fade */}
      <div onClick={onClose} style={{
        position: 'absolute', inset: 0, background: 'rgba(0,0,0,0.35)',
        zIndex: 200,
        opacity: open ? 1 : 0,
        pointerEvents: open ? 'auto' : 'none',
        transition: 'opacity 0.25s ease',
      }}></div>

      {/* Drawer panel con slide */}
      <div style={{
        position: 'absolute', top: 0, left: 0, bottom: 0, width: 300,
        background: EZ.white, zIndex: 201,
        display: 'flex', flexDirection: 'column',
        boxShadow: '4px 0 24px rgba(0,0,0,0.18)',
        transform: open ? 'translateX(0)' : 'translateX(-100%)',
        transition: 'transform 0.28s cubic-bezier(0.4,0,0.2,1)',
        borderRadius: 0,
      }}>
        {/* Header con gradiente — sin espacio vacío */}
        <div style={{
          background: EZ.gradient,
          padding: '20px 16px 16px',
          flexShrink: 0,
        }}>
          <div style={{ display: 'flex', alignItems: 'center', gap: 12 }}>
            <div style={{
              width: 48, height: 48, borderRadius: '50%',
              border: `2px solid rgba(255,255,255,0.5)`,
              display: 'flex', alignItems: 'center', justifyContent: 'center',
              background: 'rgba(255,255,255,0.1)',
              flexShrink: 0,
            }}>
              <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="white" strokeWidth="2">
                <circle cx="12" cy="8" r="4"/><path d="M20 21a8 8 0 1 0-16 0"/>
              </svg>
            </div>
            <div>
              <div style={{ fontFamily: 'Poppins', fontSize: 14, fontWeight: 600, color: EZ.white }}>{accountName || 'Company Name'}</div>
              <div style={{ fontFamily: 'Poppins', fontSize: 12, color: 'rgba(255,255,255,0.7)' }}>{username || 'operator@example.com'}</div>
            </div>
          </div>
        </div>

        {/* Nav items */}
        <div style={{ flex: 1, overflowY: 'auto' }}>
          {[
            { icon: <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>, label: 'Home', action: () => { onClose(); onNavigate('home'); } },
            { icon: <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2"><circle cx="12" cy="12" r="3"/><path d="M19.07 4.93a10 10 0 0 1 0 14.14M4.93 4.93a10 10 0 0 0 0 14.14"/></svg>, label: 'Settings', action: () => { onClose(); onNavigate('settings'); } },
            { icon: <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2"><rect x="2" y="3" width="20" height="14" rx="2"/><path d="M8 21h8M12 17v4"/></svg>, label: '3WMS (Web Manager)', action: () => {} },
          ].map((item, i) => (
            <React.Fragment key={i}>
              <div onClick={item.action} style={{
                display: 'flex', alignItems: 'center', gap: 16,
                padding: '14px 16px', cursor: 'pointer', color: EZ.black,
              }}>
                <span style={{ color: EZ.black, display: 'flex', flexShrink: 0 }}>{item.icon}</span>
                <span style={{ fontFamily: 'Poppins', fontSize: 14, fontWeight: 600, flex: 1 }}>{item.label}</span>
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke={EZ.greyLight} strokeWidth="2"><polyline points="9 18 15 12 9 6"/></svg>
              </div>
              <div style={{ height: 1, background: 'rgba(196,198,208,0.4)', marginLeft: 16 }}></div>
            </React.Fragment>
          ))}

          <div onClick={() => onNavigate('logout')} style={{
            display: 'flex', alignItems: 'center', gap: 16,
            padding: '14px 16px', cursor: 'pointer',
          }}>
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke={EZ.red} strokeWidth="2"><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" y1="12" x2="9" y2="12"/></svg>
            <span style={{ fontFamily: 'Poppins', fontSize: 14, fontWeight: 600, color: EZ.red }}>Logout</span>
          </div>
        </div>

        {/* Footer */}
        <div>
          <div style={{ padding: '6px 12px', textAlign: 'right' }}>
            <span style={{ fontFamily: 'Poppins', fontSize: 11, color: EZ.label }}>Server: {server || 'demo.shipedge.com'}</span>
          </div>
          <div style={{
            background: EZ.black, height: 64,
            display: 'flex', alignItems: 'center', justifyContent: 'space-between',
            padding: '0 16px',
          }}>
            <span style={{ fontFamily: 'Poppins', fontSize: 11, color: EZ.white }}>v1.0.0.15</span>
            <img src="../../assets/img/ENDZONE LOGO HORIZONTAL NEGATIVE.png"
              style={{ height: 28, objectFit: 'contain' }}
              onError={e => { e.target.style.display='none'; }}
            />
          </div>
        </div>
      </div>
    </>
  );
}

function HomeScreen({ onNavigate, username, accountName }) {
  return (
    <div style={{ flex: 1, overflowY: 'auto', padding: '10px 8px', background: '#FFFFFF' }}>
      <div style={{
        display: 'grid', gridTemplateColumns: 'repeat(3, 1fr)',
        gap: 4,
      }}>
        {HOME_ACTIVITIES.map(item => (
          <div key={item.id} onClick={() => item.pageId && onNavigate(item.pageId)}
            style={{
              display: 'flex', flexDirection: 'column', alignItems: 'center',
              padding: '10px 4px 8px', cursor: 'pointer',
              borderRadius: 12,
            }}>
            <img src={item.icon} style={{ width: 108, height: 108, objectFit: 'contain' }}
              onError={e => { e.target.style.background='#E2E6F2'; e.target.style.borderRadius='12px'; }} />
            <span style={{
              fontFamily: 'Poppins', fontSize: 12, fontWeight: 700,
              color: EZ.brand, textAlign: 'center', marginTop: 4, lineHeight: 1.2,
            }}>{item.name}</span>
          </div>
        ))}
      </div>
    </div>
  );
}

Object.assign(window, { DrawerMenu, HomeScreen, HOME_ACTIVITIES });
