# Milestone 01.0 — Card Model & Deck Audit

Stato: **completato nello Sprint 001**. Questo audit registra il primo incremento di dominio senza anticipare Core Game Engine, bot o networking.

## Scope implementato

- `LootCard`: identità stabile, valore e indice copia.
- `LootDeck`: 48 carte, valori 1–12, quattro copie, shuffle seedable, draw, integrità e snapshot non mutanti.
- Test headless minimale senza dipendenze esterne.
- Deck Playground separato con placeholder grafici e seed manuale.

## Scope escluso

Nessuna regola di turno, combinazione, Royal Order, Royal Reset, UI di gameplay, bot, multiplayer, Steam o modifica della bootstrap scene.

## Verifiche eseguite

- Comando test: `.\tools\development\run-core-tests.ps1` — PASS, 10 checks.
- Godot 4.3 headless import/parsing — PASS.
- Deck Playground smoke test — PASS, exit code 0.
- Bootstrap scene smoke test — PASS, exit code 0.
- `git diff --check` — PASS.

Comando playground: `& 'C:\Users\MILLER\Documents\Godot_v4.3\Godot_v4.3-stable_win64.exe' --path . --editor --scene res://scenes/debug/deck_playground.tscn`.

## Classificazione

**READY FOR MILESTONE 01.1**. Il modello Card/Deck è verificato e la fondazione tecnica non presenta blocchi critici. La milestone 01.1 non è stata iniziata.

## Commit suggerito

`feat: establish core architecture and implement deterministic card deck (milestone 01.0)`

Nessun commit o push è stato eseguito.
