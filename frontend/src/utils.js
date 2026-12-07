import { useCallback, useEffect, useState } from 'react'

// Prix en dinar tunisien (3 décimales)
export const dt = (n) => `${Number(n || 0).toFixed(3)} DT`

// Les dates du backend arrivent en ISO ("2026-12-04T20:30:00") – on gère aussi le format tableau
export function toDate(v) {
  if (!v) return null
  if (Array.isArray(v)) return new Date(v[0], v[1] - 1, v[2], v[3] || 0, v[4] || 0)
  return new Date(v)
}
export const dateFr = (v) => toDate(v)?.toLocaleDateString('fr-FR', { day: '2-digit', month: 'short', year: 'numeric' }) ?? ''
export const heureFr = (v) => (typeof v === 'string' ? v.slice(0, 5) : Array.isArray(v) ? `${String(v[0]).padStart(2, '0')}:${String(v[1]).padStart(2, '0')}` : '')
export const dateHeureFr = (v) => {
  const d = toDate(v)
  return d ? d.toLocaleString('fr-FR', { day: '2-digit', month: 'short', hour: '2-digit', minute: '2-digit' }) : ''
}
export const aujourdhui = () => new Date().toISOString().slice(0, 10)

// Libellés des enums du backend
export const TYPES = {
  SUR_PLACE: { label: 'Sur place', emoji: '🍽️' },
  A_EMPORTER: { label: 'À emporter', emoji: '🛍️' },
  LIVRAISON: { label: 'Livraison', emoji: '🛵' },
}
export const STATUTS_COMMANDE = {
  EN_ATTENTE: { label: 'En attente', couleur: 'or' },
  EN_PREPARATION: { label: 'En préparation', couleur: 'bleu' },
  PRETE: { label: 'Prête', couleur: 'vert' },
  TERMINEE: { label: 'Terminée', couleur: 'noir' },
  ANNULEE: { label: 'Annulée', couleur: 'rouge' },
}
export const STATUTS_LIVRAISON = {
  A_AFFECTER: { label: 'À affecter', couleur: 'or' },
  EN_COURS: { label: 'En cours', couleur: 'bleu' },
  LIVREE: { label: 'Livrée', couleur: 'vert' },
  ECHOUEE: { label: 'Échouée', couleur: 'rouge' },
}
export const STATUTS_RESERVATION = {
  EN_ATTENTE: { label: 'Confirmée', couleur: 'bleu' },
  TERMINEE: { label: 'Terminée', couleur: 'vert' },
  ANNULEE: { label: 'Annulée', couleur: 'rouge' },
}

// Petite icône par plat (mots-clés), sinon icône de la catégorie
const EMOJIS_PLAT = [
  ['couscous', '🍲'], ['brick', '🥟'], ['fricass', '🥖'], ['salade', '🥗'], ['slata', '🥗'], ['poulpe', '🐙'],
  ['crevette', '🦐'], ['poisson', '🐟'], ['thé', '🍵'], ['café', '☕'], ['jus', '🍹'], ['citronnade', '🍋'],
  ['rozata', '🥛'], ['boga', '🥤'], ['apla', '🥤'], ['dattes', '🌴'], ['baklawa', '🍯'], ['makroudh', '🍯'],
  ['zlebia', '🍯'], ['assida', '🍮'], ['kaak', '🍪'], ['kaaber', '🍬'], ['yoyo', '🍩'], ['debla', '🍬'],
  ['harissa', '🌶️'], ['hrous', '🌶️'], ['olives', '🫒'], ['frites', '🍟'], ['pain', '🫓'], ['kesra', '🫓'],
  ['mlewi', '🫓'], ['tastira', '🫓'], ['tabouna', '🫓'], ['ojja', '🍳'], ['kafteji', '🍳'], ['mloukhia', '🥘'],
  ['marqa', '🥘'], ['kamounia', '🥘'], ['riz', '🍚'], ['mosli', '🥘'], ['mahchi', '🫑'], ['makarouna', '🍝'],
  ['nwasser', '🍗'], ['doigts', '🥠'], ['betterave', '🥗'], ['omek', '🥗'],
]
const EMOJIS_CATEGORIE = { entr: '🥗', plat: '🍲', accomp: '🫓', dessert: '🍯', boisson: '🍵' }
export function emojiPlat(plat) {
  const nom = (plat.nom || '').toLowerCase()
  const trouve = EMOJIS_PLAT.find(([mot]) => nom.includes(mot))
  if (trouve) return trouve[1]
  const cat = (plat.categorieNom || '').toLowerCase()
  const k = Object.keys(EMOJIS_CATEGORIE).find((m) => cat.includes(m))
  return k ? EMOJIS_CATEGORIE[k] : '🍽️'
}
export const COULEURS_CARTE = ['rouge', 'bleu', 'or', 'vert']

// Hook de chargement : const { data, loading, error, reload } = useApi(() => api.plats.liste(), [])
export function useApi(fn, deps = []) {
  const [state, setState] = useState({ data: null, loading: true, error: null })
  const load = useCallback((silencieux = false) => {
    if (!silencieux) setState((s) => ({ ...s, loading: true, error: null }))
    return fn()
      .then((data) => setState({ data, loading: false, error: null }))
      .catch((e) => setState({ data: null, loading: false, error: e.message }))
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, deps)
  useEffect(() => { load() }, [load])
  return { ...state, reload: load }
}

// Recharge automatiquement des données toutes les `ms` millisecondes (écrans de gestion "en direct")
export function useAutoRefresh(reload, ms = 15000) {
  useEffect(() => {
    const t = setInterval(() => reload(true), ms)
    return () => clearInterval(t)
  }, [reload, ms])
}
