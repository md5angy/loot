# Milestone 00.1 — Game Design Specification Audit — storico

> Questo audit descrive la proposta a punti precedente. La riconciliazione attiva è [milestone-00.1.1-royal-orders.md](milestone-00.1.1-royal-orders.md).

## Executive summary

La milestone 00.1 produce una specifica di game design preliminare, coerente e reviewable per LOOT!, senza implementare gameplay, motore delle regole, AI, networking o scene di gameplay. Il nome applicazione è stato uniformato a `LOOT!` in `project.godot`.

Classificazione finale: **READY FOR DESIGN APPROVAL**.

La classificazione significa che la documentazione è pronta per il checkpoint del Game Director/Art Director. Non significa che il regolamento sia definitivo né che la milestone 00.2 possa iniziare senza approvazione umana.

## Discovery eseguita

Sono stati consultati README, AGENTS, CHANGELOG, documentazione tecnica e design, roadmap, riferimenti grafici e audit della 00.0. I riferimenti `docs/references/cover-concept-v01.png` e `gameplay-concept-v01.png` sono stati preservati e usati come base per la gerarchia visiva; non sono stati generati asset.

## Decisioni consolidate preservate

Sono state mantenute le decisioni su 48 carte, 12 tipologie con 4 copie, setup di riferimento 4 giocatori con 8 carte a testa e 16 sul tavolo, mani ordinate, rivelazioni da tavolo/estremi, tris 3, poker 5, sequenze 2, target 10 e gettoni indizio con i limiti già definiti.

## Deliverable

- `docs/design/game-design-document.md`: identità, esperienza, regolamento raccomandato, scaling, alternative e ambiguità.
- `docs/design/game-examples.md`: tre esempi dettagliati e contraddizioni individuate.
- `docs/design/decision-matrix.md`: alternative, pro/contro, impatto e raccomandazioni.
- `docs/design/balance-analysis.md`: rischi qualitativi, parametri configurabili e piano di simulazione.
- `docs/design/prototype-scope.md`: indispensabile, successivo, sperimentale ed escluso.
- `docs/design/game-design-overview.md`: overview collegata alla specifica estesa.
- `docs/design/open-questions.md`: checkpoint aggiornato.
- `docs/art_direction/art-direction-v01.md`: gerarchia visiva preliminare.
- `README.md`, `CHANGELOG.md`, `docs/milestones/roadmap.md` aggiornati.

## Regolamento proposto

La proposta raccomanda un prototipo a 4 giocatori con 8 carte private ordinate e griglia 4×4 coperta. Un turno può usare rivelazioni miste da tavolo ed estremi delle mani. Un tris può essere incassato per 3 punti oppure rischiato per tentare il poker da 5; una sequenza distinta di tre valori consecutivi vale 2. Il target 10 chiude il round corrente, poi si applicano punteggio e spareggi.

La proposta è intenzionalmente semplice e configurabile. Le scelte non consolidate sono marcate come aperte o proposte e non devono essere trattate come regole implementabili senza approvazione.

## Coerenza ed esempi

Gli esempi rispettano i vincoli del regolamento proposto: una carta per fonte accessibile, combinazioni con valori corretti, punteggi coerenti e aggiornamento dei contatori. Sono state esplicitate tre aree di possibile contraddizione: potere delle fonti miste, forza della propria mano e chiusura anticipata al target 10.

La verifica è stata documentale/manuale; non esiste ancora un simulatore e non è stata dichiarata validità statistica.

## Bilanciamento preliminare

Non è stato dichiarato alcun bilanciamento. Sono stati registrati rischi su primo giocatore, strategie dominanti, valore delle sequenze, potere degli indizi, durata e stallo. I parametri iniziali sono configurabili e il piano richiede simulazioni 2–6 giocatori e playtest.

## Checkpoint umano obbligatorio

Prima della milestone 00.2 il proprietario deve approvare o modificare almeno:

1. Distribuzione per 2–6 giocatori.
2. Rivelazioni da fonti miste oppure da una sola fonte.
3. Ripristino delle carte dopo un fallimento.
4. Regola del rischio poker e conseguenza del fallimento.
5. Validazione delle sequenze e duplicati.
6. Fine partita, round finale e spareggi.
7. Rimozione delle carte nel bottino e soglia di stallo.
8. Reset del contatore fallimenti e gestione del gettone a capienza massima.
9. Priorità e direzione della prima partita giocabile.

Per ciascun punto sono riportate alternative, vantaggi, svantaggi, impatto e raccomandazione nei documenti di design. Nessuna decisione viene presentata come approvata solo perché raccomandata.

## Verifiche finali

- Versione Godot 4.3 Stable: **PASS**, `4.3.stable.official.77dcf97d8`.
- Importazione/validazione headless: **PASS**, editor headless chiuso senza errori bloccanti.
- Avvio main scene CLI: **PASS**, eseguito con `--headless --quit-after 2`.
- Bootstrap scene: **PRESERVATA**, nessun file di gameplay introdotto.
- Nome applicazione: **PASS**, `config/name="LOOT!"`.
- Coerenza documentale: **PASS**, lettura incrociata di specifica, esempi e matrice.
- `git diff --check`: **PASS**.
- Commit/push: **NON ESEGUITI**.

## Stato Git

Il repository contiene le modifiche della milestone 00.0 non ancora committate, più le modifiche della 00.1. Non sono stati eseguiti reset, clean o sovrascritture distruttive.

## Raccomandazione

Presentare il checkpoint al proprietario e raccogliere un'approvazione esplicita o una lista di correzioni. Dopo l'approvazione, la milestone 00.2 potrà formalizzare contratti e architettura senza assumere come definitive le proposte non approvate.

## Commit suggerito

`docs: define LOOT game design specification (milestone 00.1)`

Nessun commit è stato eseguito.
