# LOOT! — The Royal Orders — Official Prototype Rulebook v0.1

Stato: **baseline ufficiale approvata per lo sviluppo e la sperimentazione del prototipo**. Questo documento è la Single Source of Truth funzionale per le milestone successive. In caso di conflitto prevalgono le decisioni approvate della milestone 00.1.1 e questo rulebook.

## 1. Identità e obiettivo

LOOT! è un gioco di memoria, deduzione e rischio per 2–6 giocatori. Ogni partita pubblica tre Royal Orders: uno Merchant, uno Explorer e uno Noble. Il primo giocatore che completa almeno un ordine vince immediatamente. Se completa più ordini nello stesso evento, si registra il completamento di tutti ma esiste una sola vittoria.

Non esistono punti, target numerico, round finale, spareggi, premi intermedi o vittorie artificiali.

## 2. Componenti e setup

Il mazzo contiene 48 carte: i valori 1–12, quattro copie per valore. Il prototipo usa questa distribuzione:

| Giocatori | Carte per giocatore | Carte centrali |
|---:|---:|---:|
| 2 | 10 | 28 |
| 3 | 10 | 18 |
| 4 | 8 | 16 |
| 5 | 6 | 18 |
| 6 | 5 | 18 |

Le mani sono ordinate per valore crescente. Le carte centrali sono coperte e le posizioni liberate restano vuote fino a Royal Reset. Ogni giocatore inizia con un gettone indizio e nessun trofeo. Gli ordini sono selezionati deterministicamente da una delle 105 configurazioni ammissibili e restano pubblici e invariati.

## 3. Ordini e trofei

Il catalogo contiene le 15 missioni in [royal-orders-catalog-v01.md](royal-orders-catalog-v01.md). Una firma è un **multinsieme** di trofei, non un insieme e non una sequenza temporale. I tre simboli sono T (tris), S (sequenza), P (poker). I trofei sono permanenti e possono concorrere contemporaneamente al progresso di più ordini. Gli ordini non vengono consumati.

## 4. Informazioni e accessibilità

Le carte della propria mano sono private; valori e posizioni delle carte avversarie non sono visibili, salvo rivelazione. Una carta centrale coperta è accessibile per selezione. Per le mani sono accessibili solo gli estremi aggiornati. Una carta temporaneamente rivelata non può essere selezionata una seconda volta nello stesso tentativo. Le rivelazioni pubbliche restano nella memoria dei giocatori anche se il tentativo fallisce.

## 5. Flusso del turno

1. Prima della prima rivelazione pubblica del proprio turno, il giocatore può usare al massimo un gettone per osservare privatamente una carta centrale coperta e ricoprirla.
2. Il giocatore rivela una prima carta accessibile. Non dichiara preventivamente il tipo di combinazione.
3. La seconda carta determina automaticamente il percorso: coppia identica = tris; due valori distinti appartenenti a una possibile finestra di tre consecutivi = sequenza; valori incompatibili = fallimento immediato.
4. Il giocatore continua con una carta accessibile alla volta, senza riselezionare carte già rivelate nel tentativo.
5. Se completa una combinazione, può applicare la regola specifica e conquista al massimo un trofeo. La vittoria viene controllata prima di qualsiasi avanzamento del turno.
6. Se fallisce, nessun trofeo viene assegnato e le carte del tentativo tornano esattamente allo stato precedente. Le informazioni pubbliche già apprese non vengono cancellate.

## 6. Riconoscimento automatico

Due valori identici avviano un tentativo di tris. Due valori distinti devono poter appartenere almeno a una finestra di tre valori consecutivi: 4–5 può completarsi con 3 o 6; 4–6 solo con 5; 1–2 solo con 3; 11–12 solo con 10. Coppie come 2–8 falliscono immediatamente. Le sequenze sono sempre costituite da tre valori distinti, senza wrap-around 11–12–1.

## 7. Tris, sequenze e poker

- **Tris:** tre copie dello stesso valore. Il giocatore può incassare T oppure rischiare il poker.
- **Sequenza:** tre valori distinti consecutivi, in qualunque ordine di rivelazione. Si incassa immediatamente S, senza estensioni ulteriori.
- **Poker:** dopo un tris, il giocatore può rivelare una quarta copia dello stesso valore. Se corretta, il tris viene sostituito da P: non vengono assegnati contemporaneamente T e P. Se errata, non si assegna alcun trofeo.

Una combinazione conquistata trasferisce le carte nella riserva delle carte conquistate. Il trofeo resta al giocatore.

## 8. Ricompattazione delle mani

Dopo ogni conquista, si rimuovono le carte dalle mani coinvolte e si ricompattano le mani in ordine crescente; gli estremi vengono aggiornati. La regola vale anche per rimozioni da mani differenti o da entrambi gli estremi della stessa mano. Una mano con una carta ha un solo estremo; una mano vuota non offre carte accessibili. Le posizioni centrali non coinvolte non cambiano e gli spazi centrali liberati restano vuoti.

## 9. Gettoni indizio

Ogni giocatore inizia con uno. Ogni due fallimenti personali consecutivi assegnano un gettone, fino a tre. Il contatore personale si azzera dopo una conquista e dopo ogni secondo fallimento consecutivo, anche se il giocatore è già a tre gettoni. Il gettone si consuma anche se il tentativo successivo fallisce. Si usa al massimo un gettone per turno e solo prima della prima rivelazione pubblica del proprio turno.

## 10. Royal Reset

Dopo due giri completi consecutivi del tavolo senza alcuna conquista, il Re ordina Royal Reset. Per quattro giocatori equivale a otto turni consecutivi conclusi senza conquista; la soglia è parametrica e si adatta al numero di giocatori. Il reset si attiva solo a conclusione di un turno, non concede un turno aggiuntivo, non assegna trofei e non determina un vincitore.

Il reset recupera tutte le 48 carte, comprese quelle conquistate, rimescola con il PRNG della partita, ridistribuisce secondo il setup, ordina le mani e ripristina la disposizione iniziale del centro. Conserva trofei, ordini e gettoni; invalida le informazioni relative alle vecchie posizioni e azzera il contatore globale. I contatori personali restano invariati. Dopo il reset si prosegue nel normale ordine dei giocatori. Royal Reset elimina la frammentazione permanente del mazzo, ma non è una garanzia matematica di terminazione.

## 11. Vittoria e casi limite

Il controllo della vittoria precede ogni avanzamento di turno o transizione successiva. Un completamento multiplo registra tutti gli ordini completati, assegna una sola vittoria e interrompe la partita. Non si aggiungono premi. Se una carta non è accessibile, non può essere usata per completare una combinazione. Il catalogo deve sempre contenere una configurazione tra le 105 ammissibili.

## 12. Parametri configurabili ed elementi sperimentali

Sono configurabili per simulazione: numero di giocatori, setup, seed PRNG, soglia Royal Reset e catalogo versionato. Sono sperimentali e da bilanciare: distribuzioni 2–6, ordine di selezione seedable, durata, vantaggio del primo giocatore, frequenza dei reset e accessibilità effettiva degli ordini. Non sono autorizzate nuove meccaniche oltre a quelle qui definite.

## 13. Ambiguità residue

Le interpretazioni tecniche raccomandate sono: un solo trofeo per turno, reset personale dopo ogni secondo fallimento anche a capienza massima, e nessun turno extra dopo Royal Reset. Non restano questioni funzionali approvate da riaprire; eventuali modifiche richiedono una nuova decisione e una nuova versione del rulebook.
