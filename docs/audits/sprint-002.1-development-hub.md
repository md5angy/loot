# Sprint 002.1 — Development Hub & Scene Navigation Audit

## Esito

La bootstrap scene è stata trasformata nel Development Hub provvisorio. L'avvio normale con F5 mantiene `project.godot` come entry point e rende raggiungibili entrambe le scene DEBUG implementate.

Classificazione: **READY FOR SPRINT 003**.

## Modifiche

- `scenes/bootstrap/project_foundation.tscn`: titolo LOOT!, sottotitolo THE ROYAL ORDERS, versione/build, pulsanti attivi e feature future disabilitate.
- `scenes/bootstrap/project_foundation.gd`: navigazione standard `change_scene_to_file` verso Deck e Game Table Playground; Exit attivo.
- `scenes/debug/deck_playground.tscn/.gd`: Back to Menu e gestione ESC.
- `scenes/debug/game_table_playground.gd`: Back to Menu e gestione ESC.
- `tests/test_navigation.gd`: transizioni headless ripetute tra Hub e Playground.
- README, CHANGELOG e roadmap aggiornati.

Il Core Engine non è stato modificato. Non sono state introdotte dipendenze, singleton o framework di routing.

## Verifiche headless

- Godot 4.3 import/parsing: **PASS**, exit code 0.
- Development Hub smoke test: **PASS**, exit code 0.
- Deck Playground smoke test: **PASS**, exit code 0.
- Game Table Playground smoke test: **PASS**, exit code 0.
- Bootstrap/navigation test: **PASS**, 8 transizioni ripetute.
- Test Card/Deck precedenti: **PASS**, 10 checks.
- Test Game Table precedenti: **PASS**, 12 gruppi.
- `git diff --check`: **PASS**.

## Verifiche funzionali coperte

- Apertura Hub con F5.
- Apertura e ritorno da Deck Playground.
- Apertura e ritorno da Game Table Playground.
- Navigazione ripetuta senza duplicazione delle scene.
- Pulsanti Back to Menu ed ESC predisposti.
- Exit attivo.
- New Game, Combination Lab e Simulation Lab chiaramente disabilitati.

## Validazione visuale

Non è stato acquisito uno screenshot automatico in questa sessione. Gli smoke test headless verificano caricamento e transizioni, ma non sostituiscono il controllo visuale a 1920×1080. Il Product Owner deve verificare manualmente hover, pressed, disabled, sovrapposizioni e leggibilità.

## Verifica manuale

1. Avviare il progetto con F5 da Godot.
2. Premere `DECK PLAYGROUND`, quindi `Back to Menu` e ripetere con ESC.
3. Premere `GAME TABLE PLAYGROUND`, quindi `Back to Menu` e ripetere con ESC.
4. Verificare che New Game, Combination Lab e Simulation Lab siano disabilitati.
5. Verificare EXIT dal Development Hub.

## Criticità residue

La validazione visuale effettiva resta manuale. Le scene DEBUG terminano la sessione corrente tornando al menu; non è prevista persistenza dello stato.

## Commit suggerito

`feat: add development hub and playground scene navigation (sprint 002.1)`

Nessun commit o push è stato eseguito.
