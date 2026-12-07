import { Link } from 'react-router-dom'
import { api } from '../api.js'
import { aujourdhui, dt, useApi, useAutoRefresh } from '../utils.js'
import { ErrorBox, Loader } from '../components/ui.jsx'

// Tableau de bord : tout est calculé à partir des listes du backend
export default function Dashboard() {
  const { data, loading, error, reload } = useApi(async () => {
    const [commandes, livraisons, reservations, ingredients, livreurs] = await Promise.all([
      api.commandes.liste(), api.livraisons.liste(), api.reservations.liste(), api.ingredients.liste(), api.livreurs.liste(),
    ])
    return { commandes, livraisons, reservations, ingredients, livreurs }
  }, [])
  useAutoRefresh(reload, 20000)

  if (loading && !data) return <Loader />
  if (error) return <ErrorBox message={error} onRetry={reload} />

  const { commandes, livraisons, reservations, ingredients, livreurs } = data
  const jour = aujourdhui()
  const duJour = commandes.filter((c) => String(c.dateCommande).startsWith(jour) && c.statut !== 'ANNULEE')
  const ca = duJour.reduce((s, c) => s + c.montantTotal, 0)
  const enAlerte = ingredients.filter((i) => i.quantiteStock <= i.seuilAlerte)

  const kpis = [
    { emoji: '💰', label: "Chiffre d'affaires du jour", valeur: dt(ca), couleur: 'rouge', to: '/commandes' },
    { emoji: '🧾', label: 'Commandes en attente', valeur: commandes.filter((c) => c.statut === 'EN_ATTENTE').length, couleur: 'or', to: '/commandes' },
    { emoji: '👨‍🍳', label: 'En préparation', valeur: commandes.filter((c) => c.statut === 'EN_PREPARATION').length, couleur: 'bleu', to: '/commandes' },
    { emoji: '🛵', label: 'Livraisons à affecter', valeur: livraisons.filter((l) => l.statut === 'A_AFFECTER').length, couleur: 'or', to: '/livraisons' },
    { emoji: '🏍️', label: 'Livreurs disponibles', valeur: `${livreurs.filter((l) => l.disponible).length}/${livreurs.length}`, couleur: 'vert', to: '/livraisons' },
    { emoji: '🪑', label: "Réservations aujourd'hui", valeur: reservations.filter((r) => r.dateReservation === jour && r.statut === 'EN_ATTENTE').length, couleur: 'bleu', to: '/reservations' },
    { emoji: '⚠️', label: 'Ingrédients en alerte', valeur: enAlerte.length, couleur: enAlerte.length ? 'rouge' : 'vert', to: '/stock' },
  ]

  return (
    <>
      <div className="panneau-tete">
        <h1 className="admin-h1">Tableau de bord</h1>
        <div className="actions">
          <Link to="/commandes?nouvelle=1" className="btn rouge">+ Nouvelle commande</Link>
          <Link to="/reservations?nouvelle=1" className="btn bleu">+ Nouvelle réservation</Link>
        </div>
      </div>
      <div className="kpis">
        {kpis.map((k) => (
          <Link to={k.to} key={k.label} className={`kpi ${k.couleur}`}>
            <span className="kpi-emoji">{k.emoji}</span>
            <strong>{k.valeur}</strong>
            <small>{k.label}</small>
          </Link>
        ))}
      </div>

      <div className="panneau bandeau-livraison">
        <img src="/img/mamie.png" alt="" />
        <div>
          <h3>Côté livraisons</h3>
          <p>
            {livraisons.filter((l) => l.statut === 'EN_COURS').length} en cours ·{' '}
            {livraisons.filter((l) => l.statut === 'A_AFFECTER').length} à affecter à un livreur.
          </p>
          <Link to="/livraisons" className="btn petit bleu">Ouvrir les livraisons</Link>
        </div>
      </div>

      {enAlerte.length > 0 && (
        <div className="panneau" style={{ marginTop: 24 }}>
          <h3>⚠️ À racheter en priorité</h3>
          <ul className="liste-simple">
            {enAlerte.map((i) => <li key={i.id}><b>{i.nom}</b> — reste {i.quantiteStock} {i.unite} (seuil : {i.seuilAlerte})</li>)}
          </ul>
        </div>
      )}
    </>
  )
}
