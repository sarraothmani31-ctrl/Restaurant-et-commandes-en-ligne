import { Navigate, Route, Routes } from 'react-router-dom'
import Layout from './pages/AdminLayout.jsx'
import Dashboard from './pages/Dashboard.jsx'
import Commandes from './pages/AdminCommandes.jsx'
import Livraisons from './pages/AdminLivraisons.jsx'
import Reservations from './pages/AdminReservations.jsx'
import Stock from './pages/AdminStock.jsx'
import Carte from './pages/AdminCarte.jsx'

// Application de gestion : réservée à l'équipe du restaurant (pas d'interface client)
export default function App() {
  return (
    <Routes>
      <Route element={<Layout />}>
        <Route index element={<Dashboard />} />
        <Route path="commandes" element={<Commandes />} />
        <Route path="livraisons" element={<Livraisons />} />
        <Route path="reservations" element={<Reservations />} />
        <Route path="stock" element={<Stock />} />
        <Route path="carte" element={<Carte />} />
      </Route>
      <Route path="*" element={<Navigate to="/" replace />} />
    </Routes>
  )
}
