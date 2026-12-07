import { useEffect, useState } from 'react'
import { useSearchParams } from 'react-router-dom'
import { api } from '../api.js'
import { dateHeureFr, dt, STATUTS_COMMANDE, TYPES, useApi, useAutoRefresh } from '../utils.js'
import { Badge, ErrorBox, Loader, Vide, useAction } from '../components/ui.jsx'
import NouvelleCommande from '../components/NouvelleCommande.jsx'
import Ticket from '../components/Ticket.jsx'

// Actions possibles selon le statut (mêmes transitions que CommandeServiceImpl)
const ACTIONS = {
  EN_ATTENTE: [
    { vers: 'EN_PREPARATION', label: 'Valider → cuisine', classe: 'bleu', ok: 'Commande validée, stock déduit ✔' },
    { vers: 'ANNULEE', label: 'Annuler', classe: 'ghost-rouge', ok: 'Commande annulée' },
  ],
  EN_PREPARATION: [
    { vers: 'PRETE', label: 'Prête ✓', classe: 'vert', ok: 'Commande prête' },
    { vers: 'ANNULEE', label: 'Annuler', classe: 'ghost-rouge', ok: 'Commande annulée, stock remis' },
  ],
  PRETE: [{ vers: 'TERMINEE', label: 'Terminer', classe: 'noir', ok: 'Commande terminée' }],
}

export default function AdminCommandes() {
  const [params, setParams] = useSearchParams()
  const [statut, setStatut] = useState('')
  const [type, setType] = useState('')
  const { data, loading, error, reload } = useApi(() => api.commandes.liste({ statut, type }), [statut, type])
  const agir = useAction(reload)
  const [nouvelle, setNouvelle] = useState(params.get('nouvelle') === '1')
  const [ticket, setTicket] = useState(null)   // commande à imprimer
  useAutoRefresh(reload, 15000)

  // Impression de l'addition : on affiche le ticket puis on ouvre la boîte d'impression
  useEffect(() => {
    if (!ticket) return
    const fin = () => setTicket(null)
    window.addEventListener('afterprint', fin)
    const t = setTimeout(() => window.print(), 150)
    return () => { clearTimeout(t); window.removeEventListener('afterprint', fin) }
  }, [ticket])

  const fermerNouvelle = () => { setNouvelle(false); if (params.get('nouvelle')) setParams({}) }

  return (
    <>
      <div className="panneau-tete">
        <h1 className="admin-h1">Commandes</h1>
        <button className="btn rouge grand" onClick={() => setNouvelle(true)}>+ Nouvelle commande</button>
      </div>
      <div className="barre-filtres">
        <div className="chips">
          <button className={`chip ${!statut ? 'actif' : ''}`} onClick={() => setStatut('')}>Tous les statuts</button>
          {Object.entries(STATUTS_COMMANDE).map(([k, s]) => (
            <button key={k} className={`chip ${statut === k ? 'actif' : ''}`} onClick={() => setStatut(k)}>{s.label}</button>
          ))}
        </div>
        <select className="recherche" value={type} onChange={(e) => setType(e.target.value)}>
          <option value="">Tous les types</option>
          {Object.entries(TYPES).map(([k, t]) => <option key={k} value={k}>{t.label}</option>)}
        </select>
      </div>

      {loading && !data && <Loader />}
      {error && <ErrorBox message={error} onRetry={reload} />}
      {data?.length === 0 && <Vide emoji="🧾">Aucune commande.</Vide>}

      <div className="liste-cartes">
        {data?.map((c) => (
          <article className="carte-gestion" key={c.id}>
            <div className="cg-tete">
              <strong>#{c.id}</strong>
              <Badge info={STATUTS_COMMANDE[c.statut]} />
              <span>{TYPES[c.type]?.emoji} {TYPES[c.type]?.label}</span>
              <span className="date">{dateHeureFr(c.dateCommande)}</span>
            </div>
            <div className="cg-client">👤 {c.nomClient} · 📞 {c.telephoneClient}</div>
            <ul className="lignes">
              {c.lignes.map((l) => <li key={l.id}><span>{l.quantite} × {l.platNom}</span><span>{dt(l.sousTotal)}</span></li>)}
            </ul>
            <div className="cg-pied">
              <strong>{dt(c.montantTotal)}</strong>
              <div className="actions">
                {(ACTIONS[c.statut] || []).map((a) => (
                  <button key={a.vers} className={`btn petit ${a.classe}`} onClick={() => agir(() => api.commandes.changerStatut(c.id, a.vers), a.ok)}>{a.label}</button>
                ))}
                {c.statut === 'TERMINEE' && (
                  <button className="btn petit noir" onClick={() => setTicket(c)}>🖨 Imprimer l'addition</button>
                )}
                {(c.statut === 'EN_ATTENTE' || c.statut === 'ANNULEE') && (
                  <button className="btn petit ghost-rouge" onClick={() => window.confirm('Supprimer cette commande ?') && agir(() => api.commandes.supprimer(c.id), 'Commande supprimée')}>🗑</button>
                )}
              </div>
            </div>
          </article>
        ))}
      </div>
      {nouvelle && <NouvelleCommande onClose={fermerNouvelle} onCreated={() => { fermerNouvelle(); reload(true) }} />}
      <Ticket commande={ticket} />
    </>
  )
}
