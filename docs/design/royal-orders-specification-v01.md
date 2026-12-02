# LOOT! — The Royal Orders Specification v0.1

Stato: **approvata come baseline del prototipo**. Il rulebook canonico è [loot-rulebook-v01.md](loot-rulebook-v01.md); questa specifica conserva la tracciabilità delle decisioni della milestone 00.1.1.

## 1. Decisione di direzione

Il sistema di vittoria a punti della milestone 00.1 è superato come regola attiva. Le combinazioni continuano a essere conquistate, ma generano trofei permanenti:

| Combinazione | Trofeo |
|---|---|
| tris | T |
| sequenza di tre valori consecutivi distinti | S |
| poker | P |

Un poker produce **solo P**, non anche T. I trofei possono concorrere contemporaneamente al progresso di più ordini. Gli ordini non vengono consumati.

La partita contiene tre ordini pubblici: uno Merchant, uno Explorer e uno Noble. Vince immediatamente il primo giocatore che completa almeno un ordine, senza round finale, spareggi o confronto di punteggi.

## 2. Regole preservate

- Mazzo da 48 carte: valori 1–12, quattro copie per valore.
- Supporto previsto: 2–6 giocatori; prototipo iniziale: 4.
- Setup di riferimento: 8 carte ordinate per giocatore e 16 carte centrali.
- Rivelazione degli estremi delle mani e delle carte centrali.
- Tris, poker a rischio, sequenze di tre valori consecutivi distinti.
- Gettoni indizio e memoria delle informazioni accessibili.

Il rischio resta invariato: dopo un tris il giocatore può conservarlo come T oppure rivelare una quarta carta; se è corretta ottiene P, se è errata perde il tentativo e non ottiene trofeo. Il catalogo degli ordini non stabilisce ancora se una partita debba assegnare più di un trofeo nello stesso turno: raccomandazione per il prototipo, un solo trofeo per combinazione completata e un solo tentativo per turno.

## 3. Semantica degli ordini

Un ordine è una stringa di simboli T/S/P. La stringa è una **multinsieme**: l'ordine di conquista non conta. Per completare `TTS` servono almeno due trofei T e uno S. Un trofeo già usato per il progresso di un ordine rimane disponibile per gli altri ordini.

Il progresso è monotono: un giocatore non perde trofei, e quindi non regredisce negli ordini. Un ordine completato chiude immediatamente la partita.

## 4. Generazione futura

La partita seleziona un ordine per famiglia usando un seed esplicito e un catalogo versionato. Lo stesso seed, catalogo e numero di giocatori deve produrre la stessa terna di ordini. La generazione non viene implementata in questa milestone.

Pipeline prevista:

1. Enumerare le 5 scelte Merchant × 5 Explorer × 5 Noble = 125 configurazioni.
2. Eliminare duplicati di firma, se introdotti da future revisioni del catalogo.
3. Eliminare la dominanza matematica: se l'insieme dei trofei richiesti da un ordine è contenuto propriamente in un altro ordine della stessa partita, l'ordine maggiore è ridondante come condizione di vittoria.
4. Applicare filtri qualitativi documentati separatamente: squilibrio, accessibilità e inutilità strategica di una categoria.
5. Selezionare deterministicamente una configurazione dalla matrice ammessa.

Il seed non può usare informazioni private della partita né lo stato nascosto delle carte.

## 5. Gettoni indizio riconciliati

Ogni giocatore inizia con un gettone. Dopo due fallimenti personali consecutivi riceve un gettone, fino a un massimo di tre. Può usarne al massimo uno per turno, prima della prima rivelazione pubblica del proprio turno, per osservare privatamente una carta centrale e ricoprirla. Il contatore si resetta dopo una combinazione riuscita oppure dopo l'assegnazione del gettone; il gettone è consumato anche se l'informazione non produce un trofeo.

## 6. Criteri di approvazione

Sono ancora richieste decisioni del product owner su: numero effettivo di ordini pubblici per modalità, eventuale premio per il giocatore che completa un ordine impossibile per gli altri, regole di ricircolo, ricompattazione delle mani dopo una conquista e validazione del limite “un trofeo per turno”. La milestone non implementa queste decisioni.

## 7. Proprietà intellettuale

LOOT! viene descritto funzionalmente come un gioco originale con valori 1–12, sequenze, trofei persistenti, ordini pubblici, gettoni indizio e rischio poker. Le differenze rispetto al concept precedente ispirato a TRIO sono di sistema, obiettivo e progressione, ma questo documento non costituisce parere legale e non dichiara il progetto sicuro o certificato. Una verifica IP sul nome, sulle regole pubblicabili, sugli asset e sui riferimenti dovrà essere prerequisito della pubblicazione commerciale.
