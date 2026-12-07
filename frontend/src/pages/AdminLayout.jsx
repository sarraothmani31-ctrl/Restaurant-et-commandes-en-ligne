import { NavLink, Outlet } from 'react-router-dom'

const LIENS = [
  { to: '/', label: 'Tableau de bord', emoji: '📊', end: true },
  { to: '/commandes', label: 'Commandes', emoji: '🧾' },
  { to: '/livraisons', label: 'Livraisons', emoji: '🛵' },
  { to: '/reservations', label: 'Réservations', emoji: '🪑' },
  { to: '/stock', label: 'Stock', emoji: '📦' },
  { to: '/carte', label: 'Carte', emoji: '🍲' },
]

export default function Layout() {
  return (
    <div className="admin">
      <aside className="admin-menu">
        <div className="admin-logo"><img src="/img/logo.png" alt="Bnayna" /></div>
        <span className="admin-titre">Espace gestion</span>
        <nav>
          {LIENS.map((l) => (
            <NavLink key={l.to} to={l.to} end={l.end}><span>{l.emoji}</span>{l.label}</NavLink>
          ))}
        </nav>
        <img src="/img/porteur.png" alt="" className="admin-deco" />
      </aside>
      <div className="admin-contenu"><Outlet /></div>
    </div>
  )
}
