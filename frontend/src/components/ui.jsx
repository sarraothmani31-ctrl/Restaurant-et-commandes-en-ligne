import { createContext, useCallback, useContext, useState } from 'react'

// ---------- Toasts (petits messages en bas de l'écran) ----------
const ToastContext = createContext(() => {})
export const useToast = () => useContext(ToastContext)

export function ToastProvider({ children }) {
  const [toasts, setToasts] = useState([])
  const toast = useCallback((message, type = 'ok') => {
    const id = Date.now() + Math.random()
    setToasts((t) => [...t, { id, message, type }])
    setTimeout(() => setToasts((t) => t.filter((x) => x.id !== id)), 4000)
  }, [])
  return (
    <ToastContext.Provider value={toast}>
      {children}
      <div className="toasts">
        {toasts.map((t) => <div key={t.id} className={`toast ${t.type}`}>{t.message}</div>)}
      </div>
    </ToastContext.Provider>
  )
}

// ---------- Petits composants ----------
export const Badge = ({ info, children }) => (
  <span className={`badge ${info?.couleur || 'noir'}`}>{children ?? info?.label}</span>
)

export const Loader = ({ texte = 'Chargement…' }) => (
  <div className="loader"><span className="spinner" />{texte}</div>
)

export const ErrorBox = ({ message, onRetry }) => (
  <div className="errorbox">
    <strong>Oups 😕</strong> {message}
    {onRetry && <button className="btn petit" onClick={() => onRetry()}>Réessayer</button>}
  </div>
)

export const Vide = ({ emoji = '🫙', children }) => (
  <div className="vide"><div className="vide-emoji">{emoji}</div>{children}</div>
)

export function Modal({ titre, onClose, children, large }) {
  return (
    <div className="modal-fond" onMouseDown={(e) => e.target === e.currentTarget && onClose()}>
      <div className={`modal ${large ? 'large' : ''}`}>
        <div className="modal-tete">
          <h3>{titre}</h3>
          <button className="btn-icone" onClick={onClose} aria-label="Fermer">✕</button>
        </div>
        {children}
      </div>
    </div>
  )
}

export const Field = ({ label, children }) => (
  <label className="champ"><span>{label}</span>{children}</label>
)

// Bande décorative inspirée des motifs tunisiens
export const Frise = () => <div className="frise" aria-hidden="true" />

// Exécute une action (appel API), affiche un message puis recharge la liste
export function useAction(reload) {
  const toast = useToast()
  return async (fn, messageOk) => {
    try {
      await fn()
      if (messageOk) toast(messageOk)
      await reload(true)
      return true
    } catch (e) {
      toast(e.message, 'erreur')
      return false
    }
  }
}
