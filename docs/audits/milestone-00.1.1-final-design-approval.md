# Milestone 00.1.1 — Final Design Approval Audit

## 1. Executive summary

La baseline ufficiale di LOOT! — The Royal Orders è stata consolidata dopo l'approvazione delle 11 decisioni del Product Owner. Il rulebook è ora la Single Source of Truth funzionale. Non sono stati implementati Core Engine, gameplay, UI, bot, networking o Steam.

Classificazione: **READY FOR NEXT MILESTONE**. La milestone è chiusa documentalmente e i quality gate tecnici disponibili sono passati. Questo non dichiara il gioco bilanciato, privo di stalli o legalmente certificato.

## 2. Stato iniziale

La 00.1.1 precedente era classificata CONDITIONALLY READY, con analisi Royal Orders già presente, ma senza Royal Reset approvato, rulebook canonico, scenari di accettazione o script riproducibile della matrice.

## 3. Matrice delle 11 decisioni approvate

| ID | Decisione | Stato |
|---|---|---|
| D01 | Catalogo 15 ordini | Consolidata |
| D02 | Dominanza: 125/20/105 | Consolidata |
| D03 | Royal Reset | Consolidata |
| D04 | Ricompattazione mani | Consolidata |
| D05 | Un trofeo per turno; P sostituisce T | Consolidata |
| D06 | Completamento multiplo, una sola vittoria | Consolidata |
| D07 | Piano simulazioni 2–6 | Approvata per fase futura |
| D08 | Verifica IP professionale | Prerequisito commerciale |
| D09 | Gettoni indizio definitivi | Consolidata |
| D10 | Tre ordini pubblici | Consolidata |
| D11 | Riconoscimento automatico | Consolidata |

## 4. Documenti creati

- `docs/design/loot-rulebook-v01.md`
- `docs/design/loot-rulebook-acceptance-scenarios-v01.md`
- `docs/decisions/ADR-0003-royal-reset-and-final-rulebook.md`
- `docs/audits/milestone-00.1.1-final-design-approval.md`
- `tools/analysis/validate-royal-orders.ps1`

## 5. Documenti modificati

Aggiornati catalogo, specification, balance/stall analysis, human review, GDD, open questions, architecture overview, roadmap, README, CHANGELOG e ADR-0002. La storia del sistema a punti resta marcata come superata.

## 6. Correzioni matematiche

Con quattro copie per valore, la rimozione di una sola copia rende già impossibile il poker di quel valore fino al ricircolo. Per 8/16/28 carte, i valori di riferimento verificati sono rispettivamente tris attesi 0,142461/1,217391/5,303423, poker attesi 0,004317/0,112242/1,262720 e finestre S complete 1,221809/5,259567/9,263003. Su tre carte: 17.296 terne, 48 tris, 640 sequenze, probabilità 0,2775% e 3,7003%, rapporto 13,33.

Sono probabilità casuali teoriche, non probabilità effettive di successo durante una partita con memoria, accessibilità e deduzione.

## 7. Script di validazione

`tools/analysis/validate-royal-orders.ps1` rappresenta esplicitamente il catalogo, enumera 125 configurazioni, calcola la dominanza, genera la matrice, verifica 20 escluse e 105 ammissibili e stampa l'elenco delle escluse. Fallisce esplicitamente su duplicati o conteggi incoerenti.

## 8. Regolamento e scenari

Il rulebook formalizza setup, ordini, informazioni, turni, riconoscimento automatico, combinazioni, trofei, gettoni, ricompattazione, Royal Reset, vittoria e casi limite. Gli scenari contengono 38 casi Given/When/Then e costituiscono la futura base dei test runtime.

## 9. Verifiche

- Validazione catalogo: **PASS**, 125 totali, 20 dominate, 105 ammissibili.
- Formule combinatorie: PASS, valori riconciliati con il brief approvato.
- Coerenza rulebook/ADR: PASS, controllo documentale.
- Scenari: PASS, 38 scenari presenti.
- Ricerca riferimenti obsoleti: **PASS**, i riferimenti residui a punti/target/round/spareggi sono solo negazioni esplicite o storia della 00.1.
- Roadmap: aggiornata con 00.1.2 futura, non iniziata.
- `git diff --check`: **PASS**.
- Godot 4.3: **PASS**, `4.3.stable.official.77dcf97d8`, entrambi i percorsi richiesti disponibili.
- Headless import/parsing: **PASS**, exit code 0.
- Bootstrap scene headless: **PASS**, exit code 0 con terminazione controllata.
- Scope: nessuna implementazione runtime introdotta.

## 10. Ambiguità residue e rischi

Restano da validare tramite simulazioni: durata, frequenza Royal Reset, vantaggio del primo giocatore, frequenza degli ordini e partite non terminate. Royal Reset non garantisce matematicamente la terminazione. La verifica IP professionale resta aperta.

## 11. Raccomandazione

Chiudere la milestone 00.1.1 e usare il rulebook come baseline per la futura milestone successiva. La milestone 00.1.2 e la 00.2 non vengono iniziate in questa attività.

## Commit suggerito

`docs: finalize Royal Orders rulebook and design approval (milestone 00.1.1)`

Nessun commit o push è stato eseguito.
