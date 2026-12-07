import { useEffect, useState } from 'react'
import { api } from '../api.js'
import { aujourdhui } from '../utils.js'
import { Field, Modal, useToast } from './ui.jsx'

// Créneaux de 30 min de 12h à 22h30
const HEURES = Array.from({ length: 22 }, (_, i) => {
  const m = 12 * 60 + i * 30
  return `${String(Math.floor(m / 60)).padStart(2, '0')}:${String(m % 60).padStart(2, '0')}`
})

// Réservation saisie par le responsable pour un client
export default function NouvelleReservation({ onClose, onCreated }) {
  const toast = useToast()
  const [form, setForm] = useState({ dateReservation: aujourdhui(), heure: '20:00', nombrePersonnes: 2, nomClient: '', telephoneClient: '' })
  const [tables, setTables] = useState([])
  const [tableId, setTableId] = useState(null)
  const [chargement, setChargement] = useState(false)
  const [envoi, setEnvoi] = useState(false)
  const maj = (k, v) => setForm((f) => ({ ...f, [k]: v }))

  // Tables libres pour le créneau choisi
  useEffect(() => {
    let annule = false
    setChargement(true)
    setTableId(null)
    api.tables.disponibles(form.dateReservation, form.heure, form.nombrePersonnes)
      .then((t) => !annule && setTables(t))
      .catch((e) => { if (!annule) { setTables([]); toast(e.message, 'erreur') } })
      .finally(() => !annule && setChargement(false))
    return () => { annule = true }
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [form.dateReservation, form.heure, form.nombrePersonnes])

  async function reserver(e) {
    e.preventDefault()
    if (!tableId) return toast('Choisis une table 👆', 'erreur')
    setEnvoi(true)
    try {
      const r = await api.reservations.creer({ ...form, tableId })
      toast(`Table ${r.numeroTable} réservée pour ${r.nomClient} ✔`)
      onCreated()
    } catch (err) {
      toast(err.message, 'erreur')
    } finally {
      setEnvoi(false)
    }
  }

  return (
    <Modal titre="Nouvelle réservation" onClose={onClose}>
      <form onSubmit={reserver}>
        <div className="grille-form">
          <Field label="Date"><input type="date" min={aujourdhui()} required value={form.dateReservation} onChange={(e) => maj('dateReservation', e.target.value)} /></Field>
          <Field label="Heure">
            <select value={form.heure} onChange={(e) => maj('heure', e.target.value)}>
              {HEURES.map((h) => <option key={h}>{h}</option>)}
            </select>
          </Field>
        </div>
        <Field label="Nombre de personnes">
          <div className="qte grand">
            <button type="button" onClick={() => maj('nombrePersonnes', Math.max(1, form.nombrePersonnes - 1))}>−</button>
            <span>{form.nombrePersonnes}</span>
            <button type="button" onClick={() => maj('nombrePersonnes', form.nombrePersonnes + 1)}>+</button>
          </div>
        </Field>

        <h4 style={{ margin: '4px 0 8px' }}>Tables libres</h4>
        {chargement ? <p>Recherche…</p> : tables.length === 0 ? (
          <div className="errorbox">Aucune table libre pour ce créneau. Essaie une autre heure.</div>
        ) : (
          <div className="tables">
            {tables.map((t) => (
              <button type="button" key={t.id} className={`table-choix ${tableId === t.id ? 'actif' : ''}`} onClick={() => setTableId(t.id)}>
                <span>🪑</span><strong>Table {t.numero}</strong><small>{t.capacite} places</small>
              </button>
            ))}
          </div>
        )}

        <div className="grille-form" style={{ marginTop: 16 }}>
          <Field label="Nom du client"><input required value={form.nomClient} onChange={(e) => maj('nomClient', e.target.value)} /></Field>
          <Field label="Téléphone"><input required value={form.telephoneClient} onChange={(e) => maj('telephoneClient', e.target.value)} inputMode="tel" /></Field>
        </div>
        <button className="btn rouge grand" disabled={envoi || !tableId}>{envoi ? 'Envoi…' : 'Enregistrer la réservation ✓'}</button>
      </form>
    </Modal>
  )
}
