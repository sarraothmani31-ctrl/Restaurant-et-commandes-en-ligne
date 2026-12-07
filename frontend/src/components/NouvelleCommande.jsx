import { useMemo, useState } from 'react'
import { api } from '../api.js'
import { dt, emojiPlat, TYPES, useApi } from '../utils.js'
import { Field, Loader, Modal, useToast } from './ui.jsx'

// Prise de commande par le responsable (après discussion avec le client)
export default function NouvelleCommande({ onClose, onCreated }) {
  const toast = useToast()
  const plats = useApi(() => api.plats.liste(), [])
  const cats = useApi(() => api.categories.liste(), [])
  const [form, setForm] = useState({ type: 'SUR_PLACE', nomClient: '', telephoneClient: '', adresse: '' })
  const [panier, setPanier] = useState({})   // platId -> quantité
  const [cat, setCat] = useState('')
  const [recherche, setRecherche] = useState('')
  const [envoi, setEnvoi] = useState(false)
  const maj = (k, v) => setForm((f) => ({ ...f, [k]: v }))

  const liste = useMemo(() => {
    const r = recherche.trim().toLowerCase()
    return (plats.data || []).filter(
      (p) => p.disponible && (!cat || String(p.categorieId) === cat) && (!r || p.nom.toLowerCase().includes(r)),
    )
  }, [plats.data, cat, recherche])

  const lignes = (plats.data || []).filter((p) => panier[p.id])
  const total = lignes.reduce((s, p) => s + p.prix * panier[p.id], 0)
  const change = (id, delta) => setPanier((c) => {
    const q = (c[id] || 0) + delta
    const copie = { ...c }
    if (q <= 0) delete copie[id]; else copie[id] = q
    return copie
  })

  async function valider(e) {
    e.preventDefault()
    if (lignes.length === 0) return toast('Ajoute au moins un plat 👆', 'erreur')
    setEnvoi(true)
    try {
      const livraison = form.type === 'LIVRAISON'
      const commande = await api.commandes.creer({
        type: form.type,
        // le backend exige un nom et un téléphone : valeurs par défaut pour le sur place / à emporter
        nomClient: form.nomClient.trim() || 'Client sur place',
        telephoneClient: form.telephoneClient.trim() || '-',
        lignes: lignes.map((p) => ({ platId: p.id, quantite: panier[p.id] })),
      })
      if (livraison) {
        try {
          await api.livraisons.planifier({ commandeId: commande.id, adresseLivraison: form.adresse })
        } catch (err) {
          toast(`Commande #${commande.id} créée, mais livraison non planifiée : ${err.message}`, 'erreur')
          onCreated(); return
        }
      }
      toast(`Commande #${commande.id} enregistrée ✔`)
      onCreated()
    } catch (err) {
      toast(err.message, 'erreur')
    } finally {
      setEnvoi(false)
    }
  }

  const livraison = form.type === 'LIVRAISON'

  return (
    <Modal titre="Nouvelle commande" onClose={onClose} large>
      {plats.loading || cats.loading ? <Loader /> : (
        <form className="commande-form" onSubmit={valider}>
          <div>
            <div className="choix-type">
              {Object.entries(TYPES).map(([cle, t]) => (
                <button type="button" key={cle} className={`type ${form.type === cle ? 'actif' : ''}`} onClick={() => maj('type', cle)}>
                  <span>{t.emoji}</span>{t.label}
                </button>
              ))}
            </div>
            <div className="grille-form">
              <Field label={livraison ? 'Nom du client' : 'Nom du client (facultatif)'}>
                <input required={livraison} value={form.nomClient} onChange={(e) => maj('nomClient', e.target.value)} />
              </Field>
              <Field label={livraison ? 'Téléphone' : 'Téléphone (facultatif)'}>
                <input required={livraison} value={form.telephoneClient} onChange={(e) => maj('telephoneClient', e.target.value)} inputMode="tel" />
              </Field>
            </div>
            {livraison && (
              <Field label="Adresse de livraison">
                <textarea required rows={2} value={form.adresse} onChange={(e) => maj('adresse', e.target.value)} />
              </Field>
            )}

            <div className="chips" style={{ marginBottom: 10 }}>
              <button type="button" className={`chip ${!cat ? 'actif' : ''}`} onClick={() => setCat('')}>Tout</button>
              {cats.data.map((c) => (
                <button type="button" key={c.id} className={`chip ${cat === String(c.id) ? 'actif' : ''}`} onClick={() => setCat(String(c.id))}>{c.nom}</button>
              ))}
            </div>
            <input className="recherche pleine" placeholder="🔎 Chercher un plat…" value={recherche} onChange={(e) => setRecherche(e.target.value)} />

            <div className="choix-plats">
              {liste.map((p) => (
                <button type="button" key={p.id} className="choix-plat" onClick={() => change(p.id, +1)}>
                  <span className="cp-emoji">{emojiPlat(p)}</span>
                  <span className="cp-nom">{p.nom}</span>
                  <b>{dt(p.prix)}</b>
                  {panier[p.id] > 0 && <i className="cp-qte">{panier[p.id]}</i>}
                </button>
              ))}
              {liste.length === 0 && <p className="gris">Aucun plat.</p>}
            </div>
          </div>

          <aside className="commande-recap">
            <h4>Commande</h4>
            {lignes.length === 0 && <p className="gris">Touche un plat pour l'ajouter.</p>}
            {lignes.map((p) => (
              <div className="ligne-recap" key={p.id}>
                <span>{p.nom}</span>
                <div className="qte">
                  <button type="button" onClick={() => change(p.id, -1)}>−</button>
                  <span>{panier[p.id]}</span>
                  <button type="button" onClick={() => change(p.id, +1)}>+</button>
                </div>
                <strong>{dt(p.prix * panier[p.id])}</strong>
              </div>
            ))}
            <div className="total"><span>Total</span><strong>{dt(total)}</strong></div>
            <button className="btn rouge grand" disabled={envoi || lignes.length === 0}>{envoi ? 'Envoi…' : 'Enregistrer la commande ✓'}</button>
          </aside>
        </form>
      )}
    </Modal>
  )
}
