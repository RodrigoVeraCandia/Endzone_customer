// Endzone — Collect / Pickup Screens

const MOCK_PICKUPS = [
  { shipNum: 'SHIP-00441', orderNumber: 'ORD-0891', slotNumber: 'A-12', tracking: 'FX1234567890', customer: 'Juan Pérez', phoneNumber: '+52 55 9876 5432', date: '2024/04/30', numBox: 2, totalSku: 3, totalItem: 5, overdue: false },
  { shipNum: 'SHIP-00398', orderNumber: 'ORD-0755', slotNumber: 'B-04', tracking: 'FX0987654321', customer: 'Ana López', phoneNumber: '+52 55 1111 2222', date: '2024/04/29', numBox: 1, totalSku: 1, totalItem: 2, overdue: true, overdueDays: 2 },
  { shipNum: 'SHIP-00412', orderNumber: 'ORD-0812', slotNumber: 'C-07', tracking: 'FX5555444433', customer: 'Carlos Ruiz', phoneNumber: '+52 55 3333 4444', date: '2024/04/30', numBox: 3, totalSku: 4, totalItem: 8, overdue: false },
];

function PickUpCard({ item, onTap }) {
  return (
    <div onClick={onTap} style={{
      background: EZ.surface, borderRadius: 24, padding: '14px 16px',
      boxShadow: '0 2px 6px rgba(0,0,0,0.08)', cursor: 'pointer', marginBottom: 10,
    }}>
      {/* Header */}
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'flex-start', marginBottom: 8 }}>
        <div style={{ display: 'flex', alignItems: 'center', gap: 6, flexWrap: 'wrap' }}>
          <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke={EZ.brand} strokeWidth="2.5">
            <circle cx="12" cy="12" r="10"/><path d="M8 12h4l2-4"/>
          </svg>
          <span style={{ fontFamily: 'Poppins', fontSize: 14, fontWeight: 700, color: EZ.brand }}>{item.shipNum}</span>
          {item.overdue && <StatusBadge type="overdue" label={`Overdue ${item.overdueDays} days`} />}
        </div>
        <span style={{ fontFamily: 'Poppins', fontSize: 13, fontWeight: 600, color: '#3C5476' }}>{item.date}</span>
      </div>

      {/* Details */}
      <div style={{ display: 'flex', flexDirection: 'column', gap: 5 }}>
        <div style={{ fontFamily: 'Poppins', fontSize: 13, fontWeight: 700, color: EZ.black }}>{item.orderNumber}</div>
        {item.slotNumber && (
          <div style={{ display: 'flex', alignItems: 'center', gap: 5, fontFamily: 'Poppins', fontSize: 12, color: EZ.greyDesc }}>
            <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2"><rect x="3" y="3" width="18" height="18" rx="2"/></svg>
            Slot: {item.slotNumber}
          </div>
        )}
        {item.tracking && (
          <div style={{ display: 'flex', alignItems: 'center', gap: 5, fontFamily: 'Poppins', fontSize: 11, color: EZ.greyDesc }}>
            <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2"><path d="M3 5h12M3 8h9m-9 3h6m4 0l4 4-4 4m4-4H9"/></svg>
            {item.tracking}
          </div>
        )}
        {item.customer && (
          <div style={{ display: 'flex', alignItems: 'center', gap: 5, fontFamily: 'Poppins', fontSize: 12, color: EZ.greyDesc }}>
            <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2"><circle cx="12" cy="8" r="4"/><path d="M20 21a8 8 0 1 0-16 0"/></svg>
            {item.customer} · {item.phoneNumber}
          </div>
        )}
      </div>

      {/* Summary */}
      <div style={{ display: 'flex', alignItems: 'center', gap: 6, marginTop: 10, fontFamily: 'Poppins', fontSize: 12, color: EZ.brand, fontWeight: 500 }}>
        <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/></svg>
        {item.numBox}
        <span style={{ color: EZ.outline }}>|</span>
        <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2"><path d="M6 2 3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4z"/><line x1="3" y1="6" x2="21" y2="6"/></svg>
        {item.totalSku}
        <span style={{ color: EZ.outline }}>|</span>
        <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2"><rect x="2" y="7" width="20" height="14" rx="2"/><path d="M16 7V5a2 2 0 0 0-2-2h-4a2 2 0 0 0-2 2v2"/></svg>
        {item.totalItem}
      </div>
    </div>
  );
}

function CollectScreen({ onNavigate }) {
  const [tab, setTab] = React.useState('pending');
  const [search, setSearch] = React.useState('');

  const filtered = MOCK_PICKUPS.filter(p =>
    p.shipNum.toLowerCase().includes(search.toLowerCase()) ||
    p.customer.toLowerCase().includes(search.toLowerCase()) ||
    p.orderNumber.toLowerCase().includes(search.toLowerCase())
  );

  return (
    <div style={{ flex: 1, display: 'flex', flexDirection: 'column', overflow: 'hidden', background: '#FFFFFF' }}>
      {/* Search */}
      <div style={{ padding: '10px 12px 0' }}>
        <TextField
          value={search}
          onChange={setSearch}
          placeholder="Search shipment, customer, order..."
        />
      </div>

      {/* Tabs */}
      <div style={{ display: 'flex', borderBottom: `1px solid ${EZ.surfaceHigh}`, padding: '0 12px', marginTop: 8 }}>
        {['pending', 'history'].map(t => (
          <button key={t} onClick={() => setTab(t)} style={{
            fontFamily: 'Poppins', fontSize: 13, fontWeight: tab === t ? 600 : 400,
            color: tab === t ? EZ.primary : EZ.grey,
            background: 'none', border: 'none', cursor: 'pointer',
            padding: '10px 16px 8px',
            borderBottom: tab === t ? `2.5px solid ${EZ.primary}` : '2.5px solid transparent',
            marginBottom: -1,
          }}>{t === 'pending' ? 'Pending' : 'History'}</button>
        ))}
      </div>

      {/* List */}
      <div style={{ flex: 1, overflowY: 'auto', padding: '10px 12px' }}>
        {filtered.length === 0
          ? <EmptyState message="No shipments found" iconSrc="../../assets/new-icons/empty_data.png" />
          : filtered.map((item, i) => (
            <PickUpCard key={i} item={item} onTap={() => onNavigate('pickup-detail', item)} />
          ))
        }
      </div>

      {/* FAB flotante */}
      <button onClick={() => onNavigate('scan')} style={{
        position: 'absolute', bottom: 16, right: 16,
        width: 52, height: 52, borderRadius: 16,
        background: EZ.gradientH, border: 'none', cursor: 'pointer',
        display: 'flex', alignItems: 'center', justifyContent: 'center',
        boxShadow: '0 4px 12px rgba(18,51,104,0.35)', zIndex: 10,
      }}>
        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="white" strokeWidth="2.5">
          <path d="M3 5h2M5 3v2M19 5h-2M19 3v2M3 19h2M5 19v2M19 19h-2M19 19v2"/>
          <rect x="7" y="7" width="10" height="10" rx="1"/>
        </svg>
      </button>
    </div>
  );
}

Object.assign(window, { PickUpCard, CollectScreen, MOCK_PICKUPS });
