import { dateHeureFr, dt, TYPES } from '../utils.js'

// Ticket d'addition : invisible à l'écran, seul élément affiché à l'impression (voir styles.css)
export default function Ticket({ commande }) {
  if (!commande) return null
  return (
    <div className="ticket-impression">
      <img src="/img/logo.png" alt="Bnayna" className="ticket-logo" />
      <p className="ticket-centre">Cuisine tunisienne · Tunisie</p>
      <hr />
      <p>Addition n° <b>{commande.id}</b></p>
      <p>{dateHeureFr(commande.dateCommande)} · {TYPES[commande.type]?.label}</p>
      <p>Client : {commande.nomClient}</p>
      <hr />
      <table>
        <tbody>
          {commande.lignes.map((l) => (
            <tr key={l.id}>
              <td>{l.quantite} × {l.platNom}</td>
              <td className="droite">{dt(l.sousTotal)}</td>
            </tr>
          ))}
        </tbody>
      </table>
      <hr />
      <p className="ticket-total"><span>TOTAL</span><b>{dt(commande.montantTotal)}</b></p>
      <hr />
      <p className="ticket-centre">Merci de votre visite !<br />يعيشك</p>
    </div>
  )
}
