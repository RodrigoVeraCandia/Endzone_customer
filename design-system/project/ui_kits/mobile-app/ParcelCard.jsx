// Endzone — Parcel Card & Parcel Management Screen

const IC = {
  bag:      <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2"><path d="M6 2 3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"/><line x1="3" y1="6" x2="21" y2="6"/><path d="M16 10a4 4 0 0 1-8 0"/></svg>,
  store:    <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>,
  person:   <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2"><circle cx="12" cy="8" r="4"/><path d="M20 21a8 8 0 1 0-16 0"/></svg>,
  location: <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2"><path d="M12 2C8.13 2 5 5.13 5 9c0 5.25 7 13 7 13s7-7.75 7-13c0-3.87-3.13-7-7-7z"/><circle cx="12" cy="9" r="2.5"/></svg>,
  truck:    <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2"><rect x="1" y="3" width="15" height="13" rx="1"/><path d="M16 8h4l3 3v5h-7V8z"/><circle cx="5.5" cy="18.5" r="2.5"/><circle cx="18.5" cy="18.5" r="2.5"/></svg>,
  box:      <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/><polyline points="3.27 6.96 12 12.01 20.73 6.96"/><line x1="12" y1="22.08" x2="12" y2="12"/></svg>,
  units:    <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2"><rect x="2" y="7" width="20" height="14" rx="2"/><path d="M16 7V5a2 2 0 0 0-2-2h-4a2 2 0 0 0-2 2v2"/></svg>,
  truckSm:  <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke={EZ.greyLight} strokeWidth="2"><rect x="1" y="3" width="15" height="13" rx="1"/><path d="M16 8h4l3 3v5h-7V8z"/><circle cx="5.5" cy="18.5" r="2.5"/><circle cx="18.5" cy="18.5" r="2.5"/></svg>,
};

function ParcelCard({ parcel, onTap, onMenuTap }) {
  const p = parcel || {};
  return (
    <div onClick={onTap} style={{
      background: EZ.surface, borderRadius: 24, padding: '14px 16px',
      boxShadow: '0 2px 6px rgba(0,0,0,0.08)', cursor: onTap ? 'pointer' : 'default',
      marginBottom: 10,
    }}>
      {/* Header */}
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', marginBottom: 8 }}>
        <div style={{ display: 'flex', flexDirection: 'column', gap: 4 }}>
          <span style={{ fontFamily: 'Poppins', fontSize: 14, fontWeight: 700, color: EZ.brand }}>{p.orderId || 'ORD-2024-00892'}</span>
          {p.slotName && (
            <span style={{
              background: EZ.sky, borderRadius: 28, padding: '2px 8px',
              fontSize: 11, fontWeight: 600, color: EZ.primary,
              fontFamily: 'Poppins', alignSelf: 'flex-start',
            }}>Slot: {p.slotName}</span>
          )}
        </div>
        <div style={{ textAlign: 'right' }}>
          <div style={{ fontFamily: 'Poppins', fontSize: 13, fontWeight: 600, color: '#3C5476' }}>{p.orderDate || '2024/04/30'}</div>
          {p.shipByDate && (
            <div style={{ fontFamily: 'Poppins', fontSize: 11, color: EZ.greyLight, marginTop: 2, display: 'flex', alignItems: 'center', gap: 3, justifyContent: 'flex-end' }}>
              {IC.truckSm} Ship by day: {p.shipByDate}
            </div>
          )}
          {onMenuTap && (
            <button onClick={e => { e.stopPropagation(); onMenuTap(); }} style={{ background: 'none', border: 'none', cursor: 'pointer', padding: 2, color: EZ.grey }}>···</button>
          )}
        </div>
      </div>

      <div style={{ height: 1, background: EZ.outline, margin: '8px 0' }}></div>

      {/* Body */}
      <div style={{ display: 'flex', flexDirection: 'column', gap: 5 }}>
        {[
          { icon: IC.bag,      text: `${p.orderNumber || 'SHP-0081'} · Ref: ${p.ref || 'PO-441'}` },
          { icon: IC.store,    text: `${p.origin || 'Shopify'} · ${p.channel || 'US-East'}` },
          { icon: IC.person,   text: `${p.customer || 'María García'} · ${p.phone || '+52 55 1234 5678'}` },
          { icon: IC.location, text: `${p.address || 'Av. Reforma 255, Mexico City'}` },
          { icon: IC.truck,    text: `${p.carrier || 'FedEx'} · ${p.method || 'Ground'}` },
        ].filter(r => r.text).map((row, i) => (
          <div key={i} style={{ display: 'flex', alignItems: 'center', gap: 6, fontFamily: 'Poppins', fontSize: 12, color: EZ.greyDesc }}>
            <span style={{ flexShrink: 0, color: EZ.grey }}>{row.icon}</span>
            <span>{row.text}</span>
          </div>
        ))}
      </div>

      {/* Footer */}
      {(p.overdue || p.unfulfilled) && (
        <div style={{ display: 'flex', alignItems: 'center', gap: 6, marginTop: 10, flexWrap: 'wrap' }}>
          {p.overdue && <StatusBadge type="overdue" label={`Overdue ${p.overdueDays || 1} day`} />}
          {p.unfulfilled && <StatusBadge type="unfulfilled" label="Unfulfilled" />}
        </div>
      )}
    </div>
  );
}

// ── Parcel Management screen ─────────────────────────────────
const PM_ITEMS = [
  { icon: '../../assets/new-icons/parcel_load_icon-branded.png', name: 'Load', pageId: 'load' },
  { icon: '../../assets/new-icons/parcel_move_icon-branded.png', name: 'Move', pageId: 'move' },
  { icon: '../../assets/new-icons/parcel-loadlist-full-branded.png', name: 'Delivery', pageId: 'delivery' },
];

function ParcelManagementScreen({ onNavigate }) {
  return (
    <div style={{ flex: 1, overflowY: 'auto', padding: '10px 8px', background: '#FFFFFF' }}>
      <div style={{ display: 'grid', gridTemplateColumns: 'repeat(3,1fr)', gap: 4 }}>
        {PM_ITEMS.map(item => (
          <div key={item.pageId} onClick={() => onNavigate(item.pageId)}
            style={{ display: 'flex', flexDirection: 'column', alignItems: 'center', padding: '10px 4px 8px', cursor: 'pointer' }}>
            <img src={item.icon} style={{ width: 108, height: 108, objectFit: 'contain' }}
              onError={e => { e.target.style.background='#E2E6F2'; e.target.style.borderRadius='12px'; }} />
            <span style={{ fontFamily: 'Poppins', fontSize: 13, fontWeight: 700, color: EZ.brand, textAlign: 'center', marginTop: 4 }}>{item.name}</span>
          </div>
        ))}
      </div>
    </div>
  );
}

Object.assign(window, { ParcelCard, ParcelManagementScreen });
