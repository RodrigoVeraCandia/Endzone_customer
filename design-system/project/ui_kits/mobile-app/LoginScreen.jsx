// Endzone — Login Screen

function LoginScreen({ onLogin }) {
  const [subdomain, setSubdomain] = React.useState('');

  return (
    <div style={{ flex: 1, display: 'flex', flexDirection: 'column', height: '100%', background: '#FFFFFF', position: 'relative', overflow: 'hidden' }}>
      {/* Corner gradient accent */}
      <div style={{
        position: 'absolute', top: -90, left: -100,
        width: 280, height: 220,
        background: EZ.gradientH,
        borderRadius: '0 0 140px 0',
      }}></div>

      {/* Login label */}
      <div style={{
        position: 'absolute', top: 60, left: 20,
        color: EZ.white, fontFamily: 'Poppins', fontSize: 22,
        fontWeight: 500, zIndex: 2,
      }}>Login</div>

      {/* Main content */}
      <div style={{ flex: 1, display: 'flex', flexDirection: 'column', justifyContent: 'center', padding: '0 20px', gap: 16, marginTop: 40 }}>
        {/* Logo */}
        <div style={{ display: 'flex', justifyContent: 'center', marginBottom: 8 }}>
          <img src="../../assets/img/endzone_full_new.png"
            style={{ height: 117, objectFit: 'contain' }}
            onError={e => { e.target.style.display='none'; }}
          />
        </div>

        {/* Subdomain field */}
        <TextField
          label="Subdomain"
          value={subdomain}
          onChange={setSubdomain}
          placeholder="your-company"
          helperText={subdomain ? `${subdomain}.shipedge.com` : 'subdomain.shipedge.com'}
        />

        {/* Login button */}
        <PrimaryButton
          label="Next"
          fullWidth
          onClick={() => subdomain && onLogin && onLogin(subdomain)}
          disabled={!subdomain}
        />
      </div>

      {/* Footer */}
      <div style={{
        padding: '12px 20px 24px',
        display: 'flex', justifyContent: 'space-between', alignItems: 'center',
      }}>
        <div style={{ display: 'flex', flexDirection: 'column' }}>
          <div style={{ fontFamily: 'Poppins', fontSize: 12, fontWeight: 600, color: EZ.black }}>
            Novacrest Systems
          </div>
          <div style={{ fontFamily: 'Poppins', fontSize: 11, color: EZ.greyDesc }}>All rights reserved</div>
        </div>
        <div style={{
          padding: '4px 10px', borderRadius: 8, border: `1px solid ${EZ.outline}`,
          fontFamily: 'Poppins', fontSize: 11, color: EZ.label, cursor: 'pointer',
        }}>EN ▾</div>
      </div>
    </div>
  );
}

Object.assign(window, { LoginScreen });
