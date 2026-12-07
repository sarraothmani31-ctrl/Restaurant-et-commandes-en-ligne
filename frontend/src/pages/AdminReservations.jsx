import { useState } from 'react'
import { useSearchParams } from 'react-router-dom'
import { api } from '../api.js'
import { aujourdhui, dateFr, heureFr, STATUTS_RESERVATION, useApi, useAutoRefresh } from '../utils.js'
import { Badge, ErrorBox, Field, Loader, Modal, Vide, useAction } from '../components/ui.jsx'
import NouvelleReservation from '../components/NouvelleReservation.jsx'

export default function AdminReservations() {
  const [params, setParams] = useSearchParams()
  const resa = useApi(() => api.reservations.liste(), [])
  const tables = useApi(() => api.tables.liste(), [])
  const recharger = async (s) => { await Promise.all([resa.reload(s), tables.reload(s)]) }
  const agir = useAction(recharger)
  useAutoRefresh(recharger, 20000)

  const [jour, setJour] = useState(aujourdhui()) // '' = toutes les dates
  const [modal, setModal] = useState(false)
  const [nouvelle, setNouvelle] = useState(params.get('nouvelle') === '1')
  const fermerNouvelle = () => { setNouvelle(false); if (params.get('nouvelle')) setParams({}) }
  const [table, setTable] = useState({ numero: '', capacite: 4 })

  if ((resa.loading && !resa.data) || (tables.loading && !tables.data)) return <Loader />
  if (resa.error || tables.error) return <ErrorBox message={resa.error || tables.error} onRetry={recharger} />

  const liste = resa.data
    .filter((r) => !jour || r.dateReservation === jour)
    .sort((a, b) => (a.dateReservation + a.heure).localeCompare(b.dateReservation + b.heure))

  async function ajouterTable(e) {
    e.preventDefault()
    const ok = await agir(() => api.tables.creer({ numero: Number(table.numero), capacite: Number(table.capacite), active: true }), 'Table ajoutée')
    if (ok) { setModal(false); setTable({ numero: '', capacite: 4 }) }
  }

  return (
    <>
      <div className="panneau-tete">
        <h1 className="admin-h1">Réservations</h1>
        <button className="btn rouge grand" onClick={() => setNouvelle(true)}>+ Nouvelle réservation</button>
      </div>
      <div className="barre-filtres">
        <Field label="Date"><input type="date" value={jour} onChange={(e) => setJour(e.target.value)} /></Field>
        <button className="chip" onClick={() => setJour('')}>Toutes les dates</button>
        <button className="chip" onClick={() => setJour(aujourdhui())}>Aujourd'hui</button>
      </div>

      {liste.length === 0 && <Vide emoji="🪑">Aucune réservation.</Vide>}
      <div className="liste-cartes">
        {liste.map((r) => (
          <article className="carte-gestion" key={r.id}>
            <div className="cg-tete">
              <strong>Table {r.numeroTable}</strong>
              <Badge info={STATUTS_RESERVATION[r.statut]} />
              <span className="date">{dateFr(r.dateReservation)} · {heureFr(r.heure)}</span>
            </div>
            <div className="cg-client">👤 {r.nomClient} · 📞 {r.telephoneClient} · {r.nombrePersonnes} pers.</div>
            <div className="actions">
              {r.statut === 'EN_ATTENTE' && <>
                <button className="btn petit vert" onClick={() => agir(() => api.reservations.terminer(r.id), 'Réservation terminée')}>Client arrivé ✓</button>
                <button className="btn petit ghost-rouge" onClick={() => agir(() => api.reservations.annuler(r.id), 'Réservation annulée')}>Annuler</button>
              </>}
              <button className="btn petit ghost-rouge" onClick={() => window.confirm('Supprimer cette réservation ?') && agir(() => api.reservations.supprimer(r.id), 'Supprimée')}>🗑</button>
            </div>
          </article>
        ))}
      </div>

      <div className="panneau" style={{ marginTop: 28 }}>
        <div className="panneau-tete">
          <h3>Tables du restaurant</h3>
          <button className="btn petit rouge" onClick={() => setModal(true)}>+ Nouvelle table</button>
        </div>
        <div className="tableau">
          {tables.data.map((t) => (
            <div className="ligne-tableau" key={t.id}>
              <span>🪑 <b>Table {t.numero}</b></span>
              <span>{t.capacite} places</span>
              <Badge info={{ couleur: t.active ? 'vert' : 'noir' }}>{t.active ? 'Active' : 'Désactivée'}</Badge>
              <div className="actions">
                <button className="btn petit" onClick={() => agir(() => api.tables.changerEtat(t.id, !t.active), 'État modifié')}>{t.active ? 'Désactiver' : 'Activer'}</button>
                <button className="btn petit ghost-rouge" onClick={() => window.confirm('Supprimer cette table ?') && agir(() => api.tables.supprimer(t.id), 'Table supprimée')}>🗑</button>
              </div>
            </div>
          ))}
        </div>
      </div>

      {modal && (
        <Modal titre="Nouvelle table" onClose={() => setModal(false)}>
          <form onSubmit={ajouterTable}>
            <div className="grille-form">
              <Field label="Numéro"><input type="number" min="1" required value={table.numero} onChange={(e) => setTable({ ...table, numero: e.target.value })} /></Field>
              <Field label="Capacité"><input type="number" min="1" required value={table.capacite} onChange={(e) => setTable({ ...table, capacite: e.target.value })} /></Field>
            </div>
            <button className="btn rouge">Enregistrer</button>
          </form>
        </Modal>
      )}
      {nouvelle && <NouvelleReservation onClose={fermerNouvelle} onCreated={() => { fermerNouvelle(); recharger(true) }} />}
    </>
  )
}
