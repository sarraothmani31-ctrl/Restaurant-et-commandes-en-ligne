// Toutes les requêtes vers le backend Spring Boot passent par ce fichier.
// Les noms des champs sont EXACTEMENT ceux des DTO / entités du backend.
const BASE = import.meta.env.VITE_API_URL || 'http://localhost:8089'

async function req(method, path, body) {
  let res
  try {
    res = await fetch(BASE + path, {
      method,
      headers: body !== undefined ? { 'Content-Type': 'application/json' } : undefined,
      body: body !== undefined ? JSON.stringify(body) : undefined,
    })
  } catch {
    throw new Error(`Impossible de joindre le serveur (${BASE}). Le backend est-il lancé ?`)
  }
  if (!res.ok) {
    let msg = `Erreur ${res.status}`
    try { msg = (await res.json()).message || msg } catch { /* pas de JSON */ }
    throw new Error(msg)
  }
  return res.status === 204 ? null : res.json()
}

// ?a=1&b=2 (ignore les valeurs vides)
const qs = (o = {}) => {
  const p = new URLSearchParams()
  Object.entries(o).forEach(([k, v]) => v !== undefined && v !== null && v !== '' && p.append(k, v))
  const s = p.toString()
  return s ? '?' + s : ''
}

export const api = {
  // ---- Carte -------------------------------------------------------------
  categories: {
    liste: () => req('GET', '/api/categories'),
    creer: (c) => req('POST', '/api/categories', c),
    modifier: (id, c) => req('PUT', `/api/categories/${id}`, c),
    supprimer: (id) => req('DELETE', `/api/categories/${id}`),
  },
  plats: {
    liste: () => req('GET', '/api/plats'),
    creer: (p) => req('POST', '/api/plats', p),
    modifier: (id, p) => req('PUT', `/api/plats/${id}`, p),
    supprimer: (id) => req('DELETE', `/api/plats/${id}`),
  },
  // ---- Commandes ---------------------------------------------------------
  commandes: {
    liste: (filtres) => req('GET', '/api/commandes' + qs(filtres)),
    parTelephone: (tel) => req('GET', `/api/commandes/client/${encodeURIComponent(tel)}`),
    creer: (c) => req('POST', '/api/commandes', c),
    changerStatut: (id, statut) => req('PATCH', `/api/commandes/${id}/statut`, { statut }),
    supprimer: (id) => req('DELETE', `/api/commandes/${id}`),
  },
  // ---- Livraisons & livreurs --------------------------------------------
  livraisons: {
    liste: (filtres) => req('GET', '/api/livraisons' + qs(filtres)),
    planifier: (l) => req('POST', '/api/livraisons', l),
    affecter: (id, livreurId) => req('PATCH', `/api/livraisons/${id}/affecter`, { livreurId }),
    changerStatut: (id, statut) => req('PATCH', `/api/livraisons/${id}/statut`, { statut }),
    supprimer: (id) => req('DELETE', `/api/livraisons/${id}`),
  },
  livreurs: {
    liste: () => req('GET', '/api/livreurs'),
    creer: (l) => req('POST', '/api/livreurs', l),
    changerDisponibilite: (id, disponible) => req('PATCH', `/api/livreurs/${id}/disponibilite${qs({ disponible })}`),
    supprimer: (id) => req('DELETE', `/api/livreurs/${id}`),
  },
  // ---- Réservations & tables --------------------------------------------
  reservations: {
    liste: () => req('GET', '/api/reservation'),
    recherche: (q) => req('GET', '/api/reservation/recherche' + qs({ q })),
    creer: (r) => req('POST', '/api/reservation', r),
    annuler: (id) => req('PATCH', `/api/reservation/${id}/annuler`),
    terminer: (id) => req('PATCH', `/api/reservation/${id}/terminer`),
    supprimer: (id) => req('DELETE', `/api/reservation/${id}`),
  },
  tables: {
    liste: () => req('GET', '/api/tables'),
    disponibles: (date, heure, personnes) => req('GET', '/api/tables/disponibles' + qs({ date, heure, personnes })),
    creer: (t) => req('POST', '/api/tables', t),
    changerEtat: (id, active) => req('PATCH', `/api/tables/${id}/etat${qs({ active })}`),
    supprimer: (id) => req('DELETE', `/api/tables/${id}`),
  },
  // ---- Stock -------------------------------------------------------------
  ingredients: {
    liste: () => req('GET', '/api/ingredients'),
    creer: (i) => req('POST', '/api/ingredients', i),
    modifier: (id, i) => req('PUT', `/api/ingredients/${id}`, i),
    ajouterStock: (id, quantite) => req('PATCH', `/api/ingredients/${id}/ajouter-stock${qs({ quantite })}`),
    supprimer: (id) => req('DELETE', `/api/ingredients/${id}`),
  },
}
