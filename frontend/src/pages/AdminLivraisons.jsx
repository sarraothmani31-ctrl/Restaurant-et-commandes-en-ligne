import { useState } from 'react'
import { api } from '../api.js'
import { dateHeureFr, dt, STATUTS_LIVRAISON, useApi, useAutoRefresh } from '../utils.js'
import { ErrorBox, Field, Loader, Modal, Badge, useAction } from '../components/ui.jsx'

const COLONNES = ['A_AFFECTER', 'EN_COURS', 'LIVREE', 'ECHOUEE']

export default function AdminLivraisons() {
  const liv = useApi(() => api.livraisons.liste(), [])
  const livreurs = useApi(() => api.livreurs.liste(), [])
  const recharger = async (s) => { await Promise.all([liv.reload(s), livreurs.reload(s)]) }
  const agir = useAction(recharger)
  useAutoRefresh(recharger, 15000)

  const [choix, setChoix] = useState({})       // livraisonId -> livreurId choisi
  const [modal, setModal] = useState(false)
  const [nouveau, setNouveau] = useState({ nom: '', prenom: '', telephone: '' })

  if ((liv.loading && !liv.data) || (livreurs.loading && !livreurs.data)) return <Loader />
  if (liv.error || livreurs.error) return <ErrorBox message={liv.error || livreurs.error} onRetry={recharger} />

  const disponibles = livreurs.data.filter((l) => l.disponible)

  async function ajouterLivreur(e) {
    e.preventDefault()
    const ok = await agir(() => api.livreurs.creer({ ...nouveau, disponible: true }), 'Livreur ajouté')
    if (ok) { setModal(false); setNouveau({ nom: '', prenom: '', telephone: '' }) }
  }

  return (
    <>
      <h1 className="admin-h1">Livraisons</h1>

      <div className="kanban">
        {COLONNES.map((col) => {
          const cartes = liv.data.filter((l) => l.statut === col)
          return (
            <div className="colonne" key={col}>
              <div className={`colonne-tete ${STATUTS_LIVRAISON[col].couleur}`}>{STATUTS_LIVRAISON[col].label} <span>{cartes.length}</span></div>
              {cartes.map((l) => (
                <article className="carte-gestion" key={l.id}>
                  <div className="cg-tete"><strong>Cmd #{l.commandeId}</strong><span className="date">{dt(l.montantTotal)}</span></div>
                  <div className="cg-client">👤 {l.nomClient} · 📞 {l.telephoneClient}</div>
                  <div className="cg-client">📍 {l.adresseLivraison}</div>
                  {l.dateLivraison && <div className="date">{dateHeureFr(l.dateLivraison)}</div>}
                  {l.livreurNomComplet && <div className="cg-client">🏍️ {l.livreurNomComplet}</div>}

                  {l.statut === 'A_AFFECTER' && (
                    <div className="actions colonne-actions">
                      <select value={choix[l.id] || ''} onChange={(e) => setChoix({ ...choix, [l.id]: e.target.value })}>
                        <option value="">Choisir un livreur…</option>
                        {disponibles.map((d) => <option key={d.id} value={d.id}>{d.prenom} {d.nom}</option>)}
                      </select>
                      <button className="btn petit bleu" disabled={!choix[l.id]} onClick={() => agir(() => api.livraisons.affecter(l.id, Number(choix[l.id])), 'Livreur affecté 🛵')}>Affecter</button>
                      <button className="btn petit ghost-rouge" onClick={() => agir(() => api.livraisons.supprimer(l.id), 'Livraison supprimée')}>🗑</button>
                    </div>
                  )}
                  {l.statut === 'EN_COURS' && (
                    <div className="actions">
                      <button className="btn petit vert" onClick={() => agir(() => api.livraisons.changerStatut(l.id, 'LIVREE'), 'Livrée ✔')}>Livrée ✓</button>
                      <button className="btn petit ghost-rouge" onClick={() => agir(() => api.livraisons.changerStatut(l.id, 'ECHOUEE'), 'Marquée échouée')}>Échouée</button>
                    </div>
                  )}
                </article>
              ))}
            </div>
          )
        })}
      </div>

      <div className="panneau" style={{ marginTop: 28 }}>
        <div className="panneau-tete">
          <h3>Livreurs</h3>
          <button className="btn petit rouge" onClick={() => setModal(true)}>+ Nouveau livreur</button>
        </div>
        <div className="tableau">
          {livreurs.data.map((l) => (
            <div className="ligne-tableau" key={l.id}>
              <span>🏍️ <b>{l.prenom} {l.nom}</b></span>
              <span>📞 {l.telephone}</span>
              <Badge info={{ couleur: l.disponible ? 'vert' : 'or' }}>{l.disponible ? 'Disponible' : 'En course'}</Badge>
              <div className="actions">
                <button className="btn petit" onClick={() => agir(() => api.livreurs.changerDisponibilite(l.id, !l.disponible), 'Disponibilité modifiée')}>
                  {l.disponible ? 'Marquer occupé' : 'Marquer dispo'}
                </button>
                <button className="btn petit ghost-rouge" onClick={() => window.confirm('Supprimer ce livreur ?') && agir(() => api.livreurs.supprimer(l.id), 'Livreur supprimé')}>🗑</button>
              </div>
            </div>
          ))}
        </div>
      </div>

      {modal && (
        <Modal titre="Nouveau livreur" onClose={() => setModal(false)}>
          <form onSubmit={ajouterLivreur}>
            <div className="grille-form">
              <Field label="Prénom"><input required value={nouveau.prenom} onChange={(e) => setNouveau({ ...nouveau, prenom: e.target.value })} /></Field>
              <Field label="Nom"><input required value={nouveau.nom} onChange={(e) => setNouveau({ ...nouveau, nom: e.target.value })} /></Field>
            </div>
            <Field label="Téléphone"><input required value={nouveau.telephone} onChange={(e) => setNouveau({ ...nouveau, telephone: e.target.value })} /></Field>
            <button className="btn rouge">Enregistrer</button>
          </form>
        </Modal>
      )}
    </>
  )
}
