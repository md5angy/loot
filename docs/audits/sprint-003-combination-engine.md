# Development Sprint 003 — Combination Engine & Risk Mechanics Audit

## Esito

Le milestone 01.4 e 01.5 sono implementate nel Core e integrate nei Playground. Il Core riconosce automaticamente tris e sequenze, gestisce la decisione tris/poker, applica il rischio poker, conquista atomicamente le carte e conclude il turno. Gettoni indizio runtime, Royal Orders runtime, Royal Reset, vittoria, bot e networking restano fuori scope.

Classificazione: **READY FOR SPRINT 004**.

## State machine effettiva

- `awaiting_first_reveal`
- `awaiting_second_reveal`
- `awaiting_tris_completion`
- `awaiting_sequence_completion`
- `awaiting_tris_poker_decision`
- `awaiting_poker_completion`
- `turn_resolution`

Una mossa illegale viene rifiutata senza mutazione. Un fallimento regolamentare ripristina le carte e conclude il turno. La decisione Risk Poker è irreversibile; Claim Tris e Risk Poker sono accettati solo nello stato appropriato.

## Funzionalità implementate

- Riconoscimento automatico dopo la seconda rivelazione.
- Sequenze non ordinate e non circolari.
- Sorgenti miste: centro, estremi propri e avversari.
- Tris in attesa di Claim/Risk.
- Poker riuscito con P e senza T.
- Poker fallito senza trofeo.
- Conquista atomica, riserva carte, ricompattazione mani e slot centrali vuoti.
- Reveal buffer massimo quattro carte.
- Eventi di dominio senza ID interni o valori futuri non autorizzati.
- Game Table Playground con trofei, carte conquistate, Claim Tris, Risk Poker e log.
- Combination Lab con 13 fixture deterministiche sul Core reale.

## File creati

- `src/core/game_event.gd`
- `src/core/combination_engine.gd`
- `tests/test_combination_engine.gd`
- `scenes/debug/combination_lab.gd`
- `scenes/debug/combination_lab.tscn`
- `docs/audits/sprint-003-combination-engine.md`

## File modificati

- `src/core/game_state.gd`
- `src/core/card_accessibility.gd`
- `src/core/player_state.gd`
- `src/core/turn_state.gd`
- `src/core/player_observation.gd`
- `scenes/debug/game_table_playground.gd`
- `scenes/bootstrap/project_foundation.gd/.tscn`
- `tests/test_navigation.gd`
- `README.md`, `CHANGELOG.md`, `docs/architecture/core-contracts-v01.md`, `docs/milestones/roadmap.md`

## Test results

- Godot 4.3 import/parsing: **PASS**.
- Card/Deck: **PASS**, 10 checks.
- Game Table: **PASS**, 12 gruppi.
- Combination Engine: **PASS**, 9 gruppi.
- Navigation: **PASS**, 10 transizioni.
- Development Hub smoke: **PASS**.
- Deck Playground smoke: **PASS**.
- Game Table Playground smoke: **PASS**.
- Combination Lab smoke: **PASS**.
- `git diff --check`: **PASS**.

## Checklist manuale

- [ ] Eseguire fixture nel Combination Lab e verificare eventi/expected.
- [ ] Provare Claim Tris e Risk Poker nel Game Table Playground.
- [ ] Verificare che un poker non assegni T.
- [ ] Verificare che un poker fallito ripristini tutte le carte.
- [ ] Verificare slot centrali vuoti e ricompattazione delle mani.
- [ ] Verificare cambio prospettiva hot-seat senza leakage.
- [ ] Verificare hover/pressed e leggibilità a 1920×1080.

## Criticità residue

Non è stata acquisita una validazione visuale con screenshot. Gli eventi sono mantenuti come ultimo batch di azione, non come event sourcing completo. I contatori personali dei fallimenti e le integrazioni di vittoria/ordini sono predisposti ma non applicati.

## Avvio

Avviare normalmente il progetto con F5 e scegliere `COMBINATION LAB` dal Development Hub. In alternativa:

```powershell
& 'C:\Users\MILLER\Documents\Godot_v4.3\Godot_v4.3-stable_win64.exe' --path . --editor --scene res://scenes/debug/combination_lab.tscn
```

## Commit suggerito

`feat: implement combination engine, trophy capture and poker risk mechanics (sprint 003)`

Nessun commit o push è stato eseguito.
