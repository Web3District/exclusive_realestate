"use client"

import { useMemo } from "react"
import { Canvas } from "@react-three/fiber"
import { OrbitControls } from "@react-three/drei"
import { lisbonBuildings, lisbonRoads } from "@/lib/osm/lisbonData"

function toLocal(lat: number, lon: number, centerLat: number, centerLon: number): [number, number] {
  const dx = (lon - centerLon) * 111320 * Math.cos(centerLat * Math.PI / 180)
  const dz = (lat - centerLat) * 111320
  return [dx, dz]
}

function SimpleCity({ centerLat, centerLon }: { centerLat: number; centerLon: number }) {
  const colors = useMemo(() => ({
    residential: "#e8e0d0",
    apartments: "#d0d8e0",
    commercial: "#e0e0e0",
    office: "#b0c4d8",
    retail: "#d4c0a0",
    industrial: "#c0c0c0",
    church: "#e0d8c0",
    school: "#d0e0c8",
    default: "#d8d8d8",
  }), [])

  return (
    <>
      {/* Ground */}
      <mesh rotation={[-Math.PI / 2, 0, 0]} position={[0, -0.1, 0]}>
        <planeGeometry args={[300, 300]} />
        <meshBasicMaterial color="#f5f5f5" />
      </mesh>

      {/* Roads */}
      {lisbonRoads.map((road, i) => {
        const segments = road.points.length - 1
        if (segments < 1) return null
        return (
          <group key={`road-${i}`}>
            {Array.from({ length: segments }).map((_, j) => {
              const [x1, z1] = toLocal(road.points[j][0], road.points[j][1], centerLat, centerLon)
              const [x2, z2] = toLocal(road.points[j + 1][0], road.points[j + 1][1], centerLat, centerLon)
              const dx = x2 - x1
              const dz = z2 - z1
              const length = Math.sqrt(dx * dx + dz * dz)
              if (length < 1) return null
              const angle = Math.atan2(dx, dz)
              return (
                <mesh key={j} position={[(x1 + x2) / 2, 0, (z1 + z2) / 2]} rotation={[0, 0, -angle]}>
                  <planeGeometry args={[road.width || 5, length]} />
                  <meshBasicMaterial color="#e0e0e0" />
                </mesh>
              )
            })}
          </group>
        )
      })}

      {/* Buildings */}
      {lisbonBuildings.map((b, i) => {
        const [x, z] = toLocal(b.lat, b.lon, centerLat, centerLon)
        const h = Math.max(2, Math.min(50, b.height))
        const w = Math.max(3, Math.min(30, b.width))
        const d = Math.max(3, Math.min(30, b.depth))
        const color = colors[b.type as keyof typeof colors] || colors.default
        return (
          <mesh key={i} position={[x, h / 2, z]}>
            <boxGeometry args={[w, h, d]} />
            <meshLambertMaterial color={color} />
          </mesh>
        )
      })}

      {/* Lighting */}
      <ambientLight args={[0xffffff, 0.6]} />
      <directionalLight position={[30, 40, 20]} intensity={0.8} />
      <hemisphereLight args={[0x87ceeb, 0x3a5a20, 0.3]} />

      {/* Controls */}
      <OrbitControls
        enablePan enableZoom enableRotate
        minDistance={5} maxDistance={200}
        maxPolarAngle={Math.PI / 2.1}
        target={[0, 5, 0]}
      />
    </>
  )
}

export default function OSMScene() {
  const centerLat = 38.70854
  const centerLon = -9.13684

  return (
    <div style={{ width: "100vw", height: "100vh", position: "relative" }}>
      <Canvas shadows camera={{ position: [40, 30, 40], fov: 50 }}>
        <SimpleCity centerLat={centerLat} centerLon={centerLon} />
      </Canvas>
      <div style={{ position: "absolute", top: 0, left: 0, right: 0, background: "rgba(0,0,0,0.85)", padding: "8px 16px", display: "flex", alignItems: "center", justifyContent: "space-between", zIndex: 100, pointerEvents: "auto" }}>
        <div style={{ display: "flex", alignItems: "center", gap: 10 }}>
          <img src="/logo-exclusive.jpg" alt="Logo" style={{ height: 32, borderRadius: 4 }} />
          <span style={{ fontSize: 14, color: "#fff", fontWeight: 600 }}>Web4City — Lisbon ({lisbonBuildings.length} buildings)</span>
        </div>
        <div style={{ display: "flex", gap: 16 }}>
          <a href="/exclusive_realestate" style={{ color: "#d4af37", textDecoration: "none", fontSize: 13, fontWeight: 500 }}>Exclusive Real Estate</a>
        </div>
      </div>
    </div>
  )
}
