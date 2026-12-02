# Development Sprint 002 — Interactive Game Table Audit

## Executive summary

Lo Sprint 002 ha completato le milestone tecniche 01.1, 01.2 e 01.3 senza introdurre logica regolamentare di combinazioni, trofei, gettoni, Royal Reset o vittoria. Il Core resta headless e separato dalla Presentation Layer. La nuova scena `Game Table Playground` usa `LootGameState` e `LootPlayerObservation`, non lo stato nascosto direttamente.

Classificazione: **READY FOR MILESTONE 01.4**. La milestone 01.4 non è stata iniziata.

## Milestone completate

### 01.1 — Game State & Player Model

Implementati `LootPlayerState`, `LootGameConfig`, `LootGameState` e `LootTurnState`. Sono presenti ID stabili, seat, nomi, mani ordinate, trofei iniziali a zero, un gettone iniziale, fallimenti personali, configurazione validata, stato partita, carte centrali, riserva conquistata, giocatore attivo, turno e contatore globale.

### 01.2 — Card Distribution & Turn Management

La partita usa `LootDeck`, distribuisce tutte le 48 carte secondo i setup 2–6, ordina le mani per valore e ID, seleziona deterministicamente il primo giocatore dal seed e ruota i turni in modo circolare. `advance_turn_debug()` è una transizione tecnica esplicita, non un'azione regolamentare definitiva.

### 01.3 — Card Accessibility & Reveal

`LootCardAccessibility` espone carte centrali occupate e soli estremi progressivi delle mani. `LootTurnState` conserva buffer e provenienza. Le rivelazioni non trasferiscono proprietà né mutano permanentemente il mazzo; `restore_revealed_cards()` ripristina il buffer. Sono gestiti mano vuota, mano con una carta, duplicati, posizioni centrali vuote, riferimenti inesistenti e selezioni già rivelate.

## Architettura e privacy

Il Core è in `src/core` e non importa scene o Presentation. La scena usa solo `LootPlayerObservation`. Le osservazioni mostrano i valori della mano del giocatore selezionato, nascondono valori avversari e centrali coperti e non espongono `card_id`. Gli ID interni restano utilizzati solo dal Core per validare riferimenti e integrità.

## File creati

- `src/core/game_config.gd`
- `src/core/player_state.gd`
- `src/core/card_reference.gd`
- `src/core/reveal_record.gd`
- `src/core/turn_state.gd`
- `src/core/card_accessibility.gd`
- `src/core/player_observation.gd`
- `src/core/game_state.gd`
- `tests/test_game_table.gd`
- `scenes/debug/game_table_playground.gd`
- `scenes/debug/game_table_playground.tscn`
- `docs/audits/sprint-002-interactive-game-table.md`

## File modificati

- `README.md`
- `CHANGELOG.md`
- `docs/architecture/architecture-overview.md`
- `docs/milestones/roadmap.md`

## Verifiche eseguite

- Godot 4.3: **PASS**, `4.3.stable.official.77dcf97d8`.
- Headless import/parsing: **PASS**, exit code 0.
- Test Sprint 001 Card/Deck: **PASS**, 10 checks.
- Test Sprint 002 Game Table: **PASS**, 12 gruppi.
- Deck Playground smoke test: **PASS**, exit code 0.
- Game Table Playground smoke test: **PASS**, exit code 0.
- Bootstrap smoke test: **PASS**, exit code 0.
- `git diff --check`: **PASS**.
- Dipendenze runtime aggiunte: **nessuna**.
- Bootstrap scene modificata: **no**.

## Comando di avvio

```powershell
& 'C:\Users\MILLER\Documents\Godot_v4.3\Godot_v4.3-stable_win64.exe' --path . --editor --scene res://scenes/debug/game_table_playground.tscn
```

## Checklist Product Owner

- [x] Distribuzione deterministica 2–6 giocatori.
- [x] Quattro giocatori visibili nel playground.
- [x] Carte centrali 4×4 e mani ordinate.
- [x] Carte locali visibili, avversarie coperte.
- [x] Estremi accessibili ed estremi progressivi.
- [x] Reveal buffer e restore.
- [x] Seed, nuova partita, reset, next turn DEBUG e prospettiva.
- [x] Feedback selezioni illegali e integrità 48 carte.
- [ ] Validazione visuale con screenshot 1920×1080.

## Criticità residue

La validazione visuale con screenshot non è stata acquisita in questa sessione; gli smoke test headless non la sostituiscono. Non sono ancora implementati riconoscimento automatico delle combinazioni, trofei, gettoni, Royal Reset, vittoria, bot o networking.

## Commit suggerito

`feat: implement game state, deterministic dealing and interactive card reveal (sprint 002)`

Nessun commit o push è stato eseguito.
