# Changelog

## 0.0.1 — Milestone 00.0

- Creata la fondazione del progetto Godot 4.3 con Compatibility Renderer.
- Aggiunta bootstrap scene avviabile con versione e pulsante Exit.
- Aggiunta struttura repository, documentazione iniziale e script PowerShell di verifica.
- Registrate visione, architettura prevista, direzione artistica, roadmap, decisioni e questioni aperte.

## 0.0.1 — Milestone 00.1

- Uniformato il nome applicazione a `LOOT!`.
- Aggiunta la specifica preliminare di game design, con regolamento raccomandato, esempi, matrice decisionale, analisi di bilanciamento e scope del prototipo.
- Aggiunto checkpoint umano con decisioni ancora da approvare.

## 0.0.2 — Milestone 00.1.1

- Introdotto The Royal Orders come nuovo sistema di vittoria documentale.
- Marcati punti, target 10, round finale e spareggi come proposta storica superata.
- Aggiunti catalogo sperimentale, analisi delle 125 configurazioni e analisi degli stalli.
- Aggiunto audit con classificazione **CONDITIONALLY READY**; nessun gameplay implementato.
- Consolidata la baseline approvata: rulebook, Royal Reset, scenari di accettazione e ADR-0003.

## 0.1.0 — Development Sprint 001

- Definiti i contratti iniziali Core/Application/Presentation.
- Implementati `LootCard` e `LootDeck` con shuffle seedable e validazione del mazzo.
- Aggiunti test headless senza dipendenze esterne e Deck Playground separato.

## 0.2.0 — Development Sprint 002

- Implementati GameConfig, PlayerState, GameState, TurnState, accessibilità e PlayerObservation.
- Aggiunte distribuzione deterministica, turni DEBUG, reveal buffer e ripristino senza mutazione permanente.
- Aggiunti test headless Game Table e scena DEBUG interattiva.

## 0.2.1 — Sprint 002.1

- Trasformata la bootstrap scene in Development Hub.
- Collegati Deck Playground e Game Table Playground con Back to Menu ed ESC.
- Aggiunti test headless delle transizioni di scena.

## 0.3.0 — Development Sprint 003

- Implementato il riconoscimento automatico di tris e sequenze.
- Implementati claim tris, rischio poker, conquista atomica e ripristino dei fallimenti.
- Aggiunti eventi di dominio, state machine esplicita e Combination Lab.
- Aggiornato Game Table Playground con trofei, carte conquistate e controlli Claim/Risk.
