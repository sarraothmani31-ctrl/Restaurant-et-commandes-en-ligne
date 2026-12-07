import { useState } from 'react'
import { api } from '../api.js'
import { dt, emojiPlat, useApi } from '../utils.js'
import { Badge, ErrorBox, Field, Loader, Modal, useAction } from '../components/ui.jsx'

const PLAT_VIDE = { nom: '', description: '', prix: '', disponible: true, categorieId: '', recette: [] }

export default function AdminCarte() {
  const plats = useApi(() => api.plats.liste(), [])
  const cats = useApi(() => api.categories.liste(), [])
  const ings = useApi(() => api.ingredients.liste(), [])
  const recharger = async (s) => { await Promise.all([plats.reload(s), cats.reload(s)]) }
  const agir = useAction(recharger)

  const [filtre, setFiltre] = useState('')
  const [modalPlat, setModalPlat] = useState(null)
  const [modalCat, setModalCat] = useState(null)

  if (plats.loading || cats.loading || ings.loading) return <Loader />
  if (plats.error || cats.error || ings.error) return <ErrorBox message={plats.error || cats.error || ings.error} onRetry={recharger} />

  // Corps attendu par PlatRequest (nom, description, prix, disponible, categorieId, recette[{ingredientId, quantiteNecessaire}])
  const versRequete = (p) => ({
    nom: p.nom, description: p.description, prix: Number(p.prix), disponible: p.disponible,
    categorieId: Number(p.categorieId),
    recette: (p.recette || []).filter((l) => l.ingredientId).map((l) => ({
      ingredientId: Number(l.ingredientId), quantiteNecessaire: Number(l.quantiteNecessaire),
    })),
  })

  async function enregistrerPlat(e) {
    e.preventDefault()
    const corps = versRequete(modalPlat)
    const ok = await agir(
      () => (modalPlat.id ? api.plats.modifier(modalPlat.id, corps) : api.plats.creer(corps)),
      modalPlat.id ? 'Plat modifié' : 'Plat ajouté',
    )
    if (ok) setModalPlat(null)
  }

  async function enregistrerCat(e) {
    e.preventDefault()
    const corps = { nom: modalCat.nom, description: modalCat.description }
    const ok = await agir(
      () => (modalCat.id ? api.categories.modifier(modalCat.id, corps) : api.categories.creer(corps)),
      'Catégorie enregistrée',
    )
    if (ok) setModalCat(null)
  }

  const liste = plats.data.filter((p) => !filtre || String(p.categorieId) === filtre)
  const majRecette = (i, champ, v) => setModalPlat({ ...modalPlat, recette: modalPlat.recette.map((l, k) => (k === i ? { ...l, [champ]: v } : l)) })

  return (
    <>
      <h1 className="admin-h1">Gestion de la carte</h1>

      {/* ---------- Catégories ---------- */}
      <div className="panneau">
        <div className="panneau-tete"><h3>Catégories</h3><button className="btn petit rouge" onClick={() => setModalCat({ nom: '', description: '' })}>+ Catégorie</button></div>
        <div className="chips">
          <button className={`chip ${!filtre ? 'actif' : ''}`} onClick={() => setFiltre('')}>Toutes</button>
          {cats.data.map((c) => (
            <span key={c.id} className="chip-groupe">
              <button className={`chip ${filtre === String(c.id) ? 'actif' : ''}`} onClick={() => setFiltre(String(c.id))}>{c.nom}</button>
              <button className="btn-icone mini" title="Modifier" onClick={() => setModalCat({ ...c })}>✏️</button>
              <button className="btn-icone mini" title="Supprimer" onClick={() => window.confirm(`Supprimer « ${c.nom} » ?`) && agir(() => api.categories.supprimer(c.id), 'Catégorie supprimée')}>🗑</button>
            </span>
          ))}
        </div>
      </div>

      {/* ---------- Plats ---------- */}
      <div className="panneau" style={{ marginTop: 20 }}>
        <div className="panneau-tete">
          <h3>Plats ({liste.length})</h3>
          <button className="btn petit rouge" onClick={() => setModalPlat({ ...PLAT_VIDE, categorieId: cats.data[0]?.id || '' })}>+ Plat</button>
        </div>
        <div className="tableau">
          {liste.map((p) => (
            <div className="ligne-tableau" key={p.id}>
              <span>{emojiPlat(p)} <b>{p.nom}</b><small className="gris"> · {p.categorieNom}</small></span>
              <span>{dt(p.prix)}</span>
              <Badge info={{ couleur: p.disponible ? 'vert' : 'noir' }}>{p.disponible ? 'Disponible' : 'Indisponible'}</Badge>
              <div className="actions">
                <button className="btn petit" onClick={() => agir(() => api.plats.modifier(p.id, versRequete({ ...p, disponible: !p.disponible })), 'Disponibilité modifiée')}>
                  {p.disponible ? 'Masquer' : 'Remettre'}
                </button>
                <button className="btn petit" onClick={() => setModalPlat({ ...p, recette: p.recette.map((l) => ({ ...l })) })}>✏️</button>
                <button className="btn petit ghost-rouge" onClick={() => window.confirm(`Supprimer « ${p.nom} » ?`) && agir(() => api.plats.supprimer(p.id), 'Plat supprimé')}>🗑</button>
              </div>
            </div>
          ))}
        </div>
      </div>

      {/* ---------- Modale plat ---------- */}
      {modalPlat && (
        <Modal titre={modalPlat.id ? 'Modifier le plat' : 'Nouveau plat'} onClose={() => setModalPlat(null)}>
          <form onSubmit={enregistrerPlat}>
            <Field label="Nom"><input required value={modalPlat.nom} onChange={(e) => setModalPlat({ ...modalPlat, nom: e.target.value })} /></Field>
            <Field label="Description"><textarea rows={2} value={modalPlat.description || ''} onChange={(e) => setModalPlat({ ...modalPlat, description: e.target.value })} /></Field>
            <div className="grille-form">
              <Field label="Prix (DT)"><input type="number" min="0.001" step="0.001" required value={modalPlat.prix} onChange={(e) => setModalPlat({ ...modalPlat, prix: e.target.value })} /></Field>
              <Field label="Catégorie">
                <select required value={modalPlat.categorieId} onChange={(e) => setModalPlat({ ...modalPlat, categorieId: e.target.value })}>
                  <option value="">—</option>
                  {cats.data.map((c) => <option key={c.id} value={c.id}>{c.nom}</option>)}
                </select>
              </Field>
            </div>
            <label className="case"><input type="checkbox" checked={modalPlat.disponible} onChange={(e) => setModalPlat({ ...modalPlat, disponible: e.target.checked })} /> Disponible à la commande</label>

            <h4 style={{ margin: '16px 0 8px' }}>Recette (ingrédients consommés pour 1 plat)</h4>
            {modalPlat.recette.map((l, i) => {
              const ing = ings.data.find((x) => String(x.id) === String(l.ingredientId))
              return (
                <div className="ligne-recette" key={i}>
                  <select value={l.ingredientId} onChange={(e) => majRecette(i, 'ingredientId', e.target.value)}>
                    <option value="">Ingrédient…</option>
                    {ings.data.map((x) => <option key={x.id} value={x.id}>{x.nom}</option>)}
                  </select>
                  <input type="number" min="0.001" step="any" placeholder="Qté" value={l.quantiteNecessaire} onChange={(e) => majRecette(i, 'quantiteNecessaire', e.target.value)} />
                  <small>{ing?.unite}</small>
                  <button type="button" className="btn-icone" onClick={() => setModalPlat({ ...modalPlat, recette: modalPlat.recette.filter((_, k) => k !== i) })}>✕</button>
                </div>
              )
            })}
            <button type="button" className="btn petit" onClick={() => setModalPlat({ ...modalPlat, recette: [...modalPlat.recette, { ingredientId: '', quantiteNecessaire: '' }] })}>+ Ingrédient</button>
            <div style={{ marginTop: 16 }}><button className="btn rouge">Enregistrer</button></div>
          </form>
        </Modal>
      )}

      {/* ---------- Modale catégorie ---------- */}
      {modalCat && (
        <Modal titre={modalCat.id ? 'Modifier la catégorie' : 'Nouvelle catégorie'} onClose={() => setModalCat(null)}>
          <form onSubmit={enregistrerCat}>
            <Field label="Nom"><input required value={modalCat.nom} onChange={(e) => setModalCat({ ...modalCat, nom: e.target.value })} /></Field>
            <Field label="Description"><input value={modalCat.description || ''} onChange={(e) => setModalCat({ ...modalCat, description: e.target.value })} /></Field>
            <button className="btn rouge">Enregistrer</button>
          </form>
        </Modal>
      )}
    </>
  )
}
