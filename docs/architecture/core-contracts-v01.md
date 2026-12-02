# LOOT! — Core Contracts v0.1

Stato: baseline tecnica iniziale per milestone 00.2–01.0. I contratti sono documentali; il primo codice implementato in questo sprint è limitato a `LootCard` e `LootDeck`.

## Confini

- **Core Engine:** dominio deterministico, headless, senza scene, nodi, grafica, input, bot, Steam o networking.
- **Application Layer:** orchestratione di sessione, seed, selezione ordini, comandi e osservazioni.
- **Presentation Layer:** scene Godot, controlli e visualizzazione; non decide regole o vittorie.
- **Bot/Network/Steam:** integrazioni future che consumano `PlayerObservation` e producono `GameAction` autorizzate.

## Contratti principali

| Contratto | Responsabilità | Vincoli |
|---|---|---|
| `Card` | Identità stabile, valore 1–12, indice copia | Identità separata dal valore; quattro copie per valore |
| `Deck` | Creazione, shuffle seedable, estrazione, integrità | 48 carte; nessun ID duplicato; nessuna grafica |
| `PlayerState` | Trofei, gettoni, fallimenti personali, mano autorizzata | Stato privato separato da quello pubblico |
| `GameState` | Stato autorevole completo | Accessibile solo al Core/Application autorizzato |
| `GameConfig` | Setup giocatori, soglie, seed, catalogo | Parametri espliciti e versionati |
| `RoyalOrder` | Famiglia, ID, multinsieme T/S/P | Ordine pubblico, non consumabile |
| `Trophy` | T, S o P conquistato | Persistente; P non implica T |
| `TurnState` | Giocatore attivo, buffer, percorso e fase | Una sola combinazione/trofeo per turno |
| `GameAction` | Comando richiesto da un giocatore o bot | Validato dal Core; nessuna informazione nascosta |
| `GameEvent` | Risultato deterministico di un'azione | Auditabile e riproducibile con stesso seed |
| `PlayerObservation` | Vista autorizzata per un giocatore | Non contiene carte private altrui o stato nascosto |
| `RandomSource` | Sequenza pseudo-casuale seedable | Seed e stato serializzabili; nessuna casualità globale |

## Stato e informazione

`GameState` può contenere l'ordine completo del mazzo e le posizioni reali, ma non deve essere passato a bot, client o Presentation Layer. Ogni `PlayerObservation` viene derivata dallo stato autorevole secondo il giocatore destinatario. Le informazioni pubblicamente rivelate sono eventi condivisi; le osservazioni private restano del giocatore autorizzato.

## Determinismo

Con identici `GameConfig`, seed, azioni valide e stato iniziale, il Core deve produrre la stessa sequenza di `GameEvent`. Royal Reset consuma il solo `RandomSource` della partita. Il Core non deve leggere orologio, filesystem, input o rete per decidere una regola.

## Azioni ed eventi futuri

Azioni implementate nel Core: `RevealCard`, `ClaimTris`, `RiskPoker`; `EndTurn` resta solo DEBUG. Eventi implementati: `card_revealed`, `combination_recognized`, `tris_ready_for_decision`, `poker_attempt_started`, `combination_conquered`, `attempt_failed`, `trophy_awarded`, `cards_restored`, `turn_concluded`, `next_player`. `UseClue`, Royal Reset, ordini e vittoria restano punti di integrazione futuri.
