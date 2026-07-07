export default function ExclusiveRealestatePage() {
  return (
    <div style={{ width: "100vw", height: "100vh", display: "flex", flexDirection: "column", alignItems: "center", background: "#0a0a0a" }}>
      {/* Logo */}
      <div style={{ padding: "12px 0", display: "flex", alignItems: "center", gap: 12, background: "#0a0a0a", width: "100%", justifyContent: "center" }}>
        <img src="/logo-exclusive.jpg" alt="Exclusive Lisbon" style={{ height: 40, borderRadius: 4 }} />
      </div>
      {/* Embedded Sofia demo */}
      <iframe
        src="https://sofia-lisbon-demo.preview.emergentagent.com/"
        style={{ flex: 1, width: "100%", border: "none" }}
        title="Sofia Lisbon Real Estate Demo"
        loading="eager"
      />
    </div>
  )
}
