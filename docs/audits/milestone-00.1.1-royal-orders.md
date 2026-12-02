# Milestone 00.1.1 — Royal Orders Game Design Reconciliation

## 1. Riepilogo esecutivo

La documentazione di LOOT! è stata riconciliata con il sistema **The Royal Orders**. Il precedente sistema a punti è storico e superato; il nuovo criterio di vittoria è il primo completamento di uno dei tre ordini reali pubblici. Non sono stati implementati gameplay, UI, bot, networking, generatore o Core Game Engine.

## 2. Decisioni consolidate

- 48 carte, 12 valori, quattro copie ciascuno.
- Supporto 2–6, prototipo a 4 giocatori con 8+16.
- Mani ordinate, estremi e centro rivelabili.
- Trofei T tris, S sequenza, P poker; P non produce T.
- Trofei permanenti, concorrenti su più ordini, ordini non consumati.
- Tre ordini pubblici: uno Merchant, uno Explorer, uno Noble.
- Vittoria immediata al primo ordine completato.
- Gettone iniziale, uno ogni due fallimenti consecutivi, massimo 3, massimo uno per turno, prima della prima rivelazione pubblica del proprio turno, osservazione privata di una carta centrale, reset su successo o assegnazione.

## 3. Documenti creati e modificati

Creati: `royal-orders-specification-v01.md`, `royal-orders-catalog-v01.md`, `royal-orders-balance-analysis-v01.md`, `royal-orders-stall-analysis-v01.md`, `royal-orders-human-review-v01.md` e questo audit.

Aggiornati: Game Design Document, overview, esempi, matrice decisionale, analisi di bilanciamento, scope prototipo, open questions, architettura, roadmap, README, CHANGELOG, art direction, review package e ADR-0002. I documenti precedenti non vengono cancellati: le proposte a punti sono marcate come superate.

## 4. Risultati matematici

Le configurazioni teoriche sono 125. Il catalogo v0.1 non contiene duplicati di firma. Il filtro matematico di dominanza esclude 20 configurazioni e lascia **105 configurazioni ammissibili**. Squilibrio e inutilità strategica restano filtri qualitativi da validare.

Per campioni casuali di 8 carte: tris attesi 0,142, poker attesi 0,004, finestre consecutive complete attese 1,222. Per 16 carte: 1,217, 0,112 e 5,260. Sono valori teorici, non predizioni di una partita con memoria e deduzione.

## 5. Bilanciamento e stalli

Rischi principali: rarità eccessiva di P, possibile dominanza di S, affidabilità di T, ordini lunghi, vantaggio del primo giocatore e frammentazione causata dal consumo delle carte. Sono state proposte tre strategie di ricircolo: riserva comune controllata, ricircolo solo allo stallo, riserva tampone preventiva. Nessuna è stata adottata.

Non è dimostrato che gli stalli siano impossibili. Sono distinti stallo del contenuto e stallo di accessibilità legale; la terminazione garantita richiede un'invariante o una politica di ricircolo approvata.

## 6. Proprietà intellettuale

Sono documentate differenze funzionali rispetto al precedente concept ispirato a TRIO. Non viene dichiarata sicurezza o certificazione legale. La verifica IP è prerequisito della futura pubblicazione commerciale.

## 7. Verifiche eseguite

- Lettura incrociata della documentazione esistente e conservazione delle modifiche locali.
- Enumerazione riproducibile delle 125 configurazioni e verifica del conteggio 105/20.
- Verifica manuale delle formule combinatorie e della matrice.
- Controllo dei riferimenti al sistema a punti e classificazione come storico/superato.
- Godot headless import: **BLOCKED**, l'eseguibile `Godot_v4.3-stable_win64_console.exe` non è disponibile nei percorsi verificati; bootstrap scene verificata staticamente tramite `project.godot` e connessioni della scena.
- `git diff --check`: **PASS**.
- Controllo dello scope: nessun Core Engine, UI gameplay, bot, networking o generatore introdotto.

## 8. Decisioni ancora richieste

Catalogo e criteri qualitativi, ricircolo, ricompattazione delle mani, limite trofei per turno, casi simultanei e piano di simulazione 2–6 giocatori.

## 9. Classificazione finale

**CONDITIONALLY READY** — pronta per revisione e approvazione del design, non pronta per iniziare la milestone 00.2.

## Commit suggerito

`docs: introduce Royal Orders game design (milestone 00.1.1)`

Nessun commit o push è stato eseguito.
