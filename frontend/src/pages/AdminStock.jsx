import { useState } from 'react'
import { api } from '../api.js'
import { useApi, useAutoRefresh } from '../utils.js'
import { ErrorBox, Field, Loader, Modal, Vide, useAction } from '../components/ui.jsx'

const VIDE = { nom: '', unite: 'kg', quantiteStock: 0, seuilAlerte: 0 }

export default function AdminStock() {
  const { data, loading, error, reload } = useApi(() => api.ingredients.liste(), [])
  const agir = useAction(reload)
  useAutoRefresh(reload, 20000)

  const [modal, setModal] = useState(null)   // null | { id?, ...ingredient }
  const [ajout, setAjout] = useState({})     // id -> quantité à ajouter

  if (loading && !data) return <Loader />
  if (error) return <ErrorBox message={error} onRetry={reload} />

  async function enregistrer(e) {
    e.preventDefault()
    const corps = {
      nom: modal.nom, unite: modal.unite,
      quantiteStock: Number(modal.quantiteStock), seuilAlerte: Number(modal.seuilAlerte),
    }
    const ok = await agir(
      () => (modal.id ? api.ingredients.modifier(modal.id, corps) : api.ingredients.creer(corps)),
      modal.id ? 'Ingrédient modifié' : 'Ingrédient ajouté',
    )
    if (ok) setModal(null)
  }

  const reappro = async (i) => {
    const q = Number(ajout[i.id])
    if (!q || q <= 0) return
    if (await agir(() => api.ingredients.ajouterStock(i.id, q), `+${q} ${i.unite} de ${i.nom}`)) setAjout({ ...ajout, [i.id]: '' })
  }

  const trie = [...data].sort((a, b) => a.nom.localeCompare(b.nom))
  const alertes = data.filter((i) => i.quantiteStock <= i.seuilAlerte).length

  return (
    <>
      <div className="panneau-tete">
        <h1 className="admin-h1">Stock des ingrédients</h1>
        <button className="btn rouge" onClick={() => setModal({ ...VIDE })}>+ Ingrédient</button>
      </div>
      {alertes > 0 && <div className="errorbox">⚠️ {alertes} ingrédient(s) sous le seuil d'alerte.</div>}
      {data.length === 0 && <Vide emoji="📦">Aucun ingrédient.</Vide>}

      <div className="tableau">
        {trie.map((i) => {
          const alerte = i.quantiteStock <= i.seuilAlerte
          const max = Math.max(i.seuilAlerte * 3, i.quantiteStock, 1)
          return (
            <div className={`ligne-tableau stock ${alerte ? 'alerte' : ''}`} key={i.id}>
              <div className="stock-nom">
                <b>{i.nom}</b>
                <small>{i.quantiteStock} {i.unite} · seuil {i.seuilAlerte}</small>
              </div>
              <div className="jauge"><div className={alerte ? 'rouge' : 'vert'} style={{ width: `${Math.min(100, (i.quantiteStock / max) * 100)}%` }} /></div>
              <div className="actions">
                <input className="mini" type="number" min="0" step="any" placeholder="+ qté" value={ajout[i.id] || ''}
                       onChange={(e) => setAjout({ ...ajout, [i.id]: e.target.value })} />
                <button className="btn petit vert" onClick={() => reappro(i)}>Réappro</button>
                <button className="btn petit" onClick={() => setModal({ ...i })}>✏️</button>
                <button className="btn petit ghost-rouge" onClick={() => window.confirm(`Supprimer ${i.nom} ?`) && agir(() => api.ingredients.supprimer(i.id), 'Ingrédient supprimé')}>🗑</button>
              </div>
            </div>
          )
        })}
      </div>

      {modal && (
        <Modal titre={modal.id ? 'Modifier l’ingrédient' : 'Nouvel ingrédient'} onClose={() => setModal(null)}>
          <form onSubmit={enregistrer}>
            <Field label="Nom"><input required value={modal.nom} onChange={(e) => setModal({ ...modal, nom: e.target.value })} /></Field>
            <div className="grille-form">
              <Field label="Unité (kg, L, pièce…)"><input required value={modal.unite || ''} onChange={(e) => setModal({ ...modal, unite: e.target.value })} /></Field>
              <Field label="Quantité en stock"><input type="number" min="0" step="any" required value={modal.quantiteStock} onChange={(e) => setModal({ ...modal, quantiteStock: e.target.value })} /></Field>
            </div>
            <Field label="Seuil d'alerte"><input type="number" min="0" step="any" required value={modal.seuilAlerte} onChange={(e) => setModal({ ...modal, seuilAlerte: e.target.value })} /></Field>
            <button className="btn rouge">Enregistrer</button>
          </form>
        </Modal>
      )}
    </>
  )
}
