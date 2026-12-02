# Milestone 00.0 — Project Foundation Audit

## Executive summary

La fondazione tecnica e documentale di LOOT! è stata predisposta senza implementare gameplay, regole, bot, networking o dipendenze esterne. La bootstrap scene è configurata come main scene e il progetto supera la validazione headless eseguita.

Classificazione finale: **CONDITIONALLY READY**.

La condizione è la modifica locale preesistente in `project.godot`: il branch contieneva già `config/name="Loot!"` al posto del valore richiesto `LOOT!`. È stata preservata per non sovrascrivere una modifica dell'utente; va confermata o corretta dal proprietario prima della milestone 00.1. La verifica manuale nell'editor non è stata eseguita in questa sessione.

## Ambiente verificato

- Root: `C:\Users\MILLER\Documents\GitHub\loot`.
- Branch: `main`, tracking `origin/main`.
- Godot editor e console presenti nel percorso indicato dal brief.
- Versione rilevata: `4.3.stable.official.77dcf97d8`.
- Nessuna dipendenza GUT, GodotSteam o MCP installata.

## Stato Git iniziale e finale

Stato iniziale: `main...origin/main`, con una sola modifica locale preesistente: `M project.godot`.

Stato finale: la stessa modifica a `project.godot` è stata preservata; sono stati aggiunti i file della milestone e aggiornati README, `.gitignore` e configurazione del progetto. Non sono stati eseguiti commit, push, reset o clean.

## File creati e modificati

- Configurazione: `project.godot`, `.gitignore`.
- Documentazione: `README.md`, `AGENTS.md`, `CHANGELOG.md` e i documenti in `docs/design`, `docs/architecture`, `docs/art_direction`, `docs/milestones`, `docs/decisions`.
- Bootstrap: `scenes/bootstrap/project_foundation.tscn` e `project_foundation.gd`.
- Tooling: `tools/development/check-godot.ps1`, `run-project.ps1`, `validate-project.ps1`.
- Struttura: directory logiche in `src`, `scenes`, `assets`, `content`, `tests`, `tools` e `docs`, con `.gitkeep` solo nelle directory vuote necessarie.

## Decisioni tecniche

- Godot 4.3 Stable e Compatibility Renderer.
- Viewport logica 1920×1080, override iniziale 1280×720, finestra ridimensionabile.
- Scaling `canvas_items`, adatto a una UI 2D di gioco di carte.
- Main scene minimale con sfondo verde scuro, accenti dorati, titolo, milestone, versione e pulsante Exit.
- Gli script accettano il percorso dell'eseguibile Godot come parametro e non richiedono modifiche globali al PATH.

## Comandi eseguiti e risultati

1. Verifica file e versione Godot: **PASS**, eseguibile editor/console presente; versione 4.3 Stable.
2. `check-godot.ps1 -GodotPath <console>`: **PASS**.
3. `validate-project.ps1 -GodotPath <console>`: **PASS**, importazione/editor headless completati senza errori bloccanti.
4. `Godot --headless --path . --quit-after 2`: **PASS**, main scene caricata senza errori runtime rilevati.
5. Parsing GDScript: **PASS** tramite avvio headless/editor.
6. `.gitignore`: **PASS**, `.godot/` esclusa; nessun file temporaneo o credenziale rilevato dalla scansione.
7. `git diff --check`: **PASS**.
8. Documentazione richiesta: **PASS** per i documenti previsti e il presente audit.
9. Avvio dall'editor: **NON ESEGUITO** manualmente; la main scene è configurata e l'avvio CLI è stato verificato.

## Riferimenti grafici

Sono presenti `docs/references/cover-concept-v01.png` e `docs/references/gameplay-concept-v01.png`. Sono stati solo documentati; non sono stati generati asset sostitutivi o definitivi.

## Problemi e limitazioni

- Il valore application name locale è `Loot!`, modifica preesistente da preservare; il brief richiede `LOOT!`.
- La verifica manuale nell'editor non è stata effettuata.
- Non sono stati installati framework di test o adapter Steam, come richiesto.

## Questioni aperte

Le questioni di game design sono raccolte in `docs/design/open-questions.md` e `docs/design/game-design-overview.md`; includono distribuzione 2–6 giocatori, fine partita, pareggi, esaurimento, stalli, sequenze, rischio, ripristino, contatore fallimenti e bilanciamento. Restano inoltre da validare nome e proprietà intellettuale di LOOT!.

## Definition of Done

- [x] Repository organizzato.
- [x] Godot 4.3 verificato.
- [x] Progetto configurato e avviabile via CLI.
- [x] Bootstrap scene presente e funzionante in headless.
- [x] Validazione headless senza errori bloccanti.
- [x] Documentazione iniziale disponibile.
- [x] Questioni aperte registrate.
- [x] Nessuna dipendenza non autorizzata introdotta.
- [x] Nessun gameplay prematuro implementato.
- [ ] Conferma umana del valore esatto dell'application name e verifica manuale nell'editor.

## Raccomandazioni per 00.1

Confermare `LOOT!` come application name, approvare la visione preliminare e formalizzare regole, distribuzioni, condizioni di fine partita, fallimenti, sequenze e bilanciamento prima di creare il Core Engine.

## Commit suggerito

`chore: establish LOOT project foundation (milestone 00.0)`

Nessun commit è stato eseguito.
