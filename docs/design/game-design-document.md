# LOOT! — Game Design Document v0.1.1

Stato: proposta per approvazione umana, riconciliata con The Royal Orders. Questo documento non autorizza ancora l'implementazione del motore di gioco.

> **Riconciliazione 00.1.1:** il sistema di punti, il target 10, il round finale e gli spareggi sono superati come regole attive. Le sezioni storiche restano per tracciare la decisione precedente.

## 1. Identità

LOOT! è un gioco di carte fantasy 2D in cui i giocatori costruiscono combinazioni usando memoria, deduzione e lettura del rischio. Il tavolo è un bottino condiviso: ogni carta osservata può aiutare tutti, ma solo chi completa la combinazione conquista il trofeo.

### Esperienza desiderata

Il giocatore deve imparare in pochi minuti: guardare, ricordare, scegliere una carta accessibile e decidere quando fermarsi. La padronanza nasce dalla gestione delle informazioni incomplete, dalla lettura delle preferenze avversarie e dalla scelta tra trofeo sicuro e rischio.

### Target e durata

Target principale: giocatori casual e mid-core di giochi di carte, dai 12 anni in su, interessati a partite leggibili ma con spazio per decisioni. Durata obiettivo: 10–20 minuti in 4 giocatori; 8–15 minuti in 2–3; 15–25 minuti in 5–6. Sono obiettivi da verificare con simulazioni.

### Equilibrio dei fattori

- Memoria: alta; le carte rivelate temporaneamente devono essere ricordate.
- Deduzione: alta; le scelte avversarie e le posizioni consentono inferenze.
- Strategia: media/alta; bisogna valutare accessibilità, progresso sugli ordini e rischio.
- Fortuna: media/bassa; il mazzo iniziale è casuale, ma le informazioni raccolte devono pesare più del caso nel medio periodo.

### Identità distintiva

Il tratto distintivo è il rischio esplicito dopo un tris e la corsa a ordini pubblici: il giocatore può consolidare un trofeo tris oppure esporre una quarta carta per cercare un trofeo poker, perdendo la combinazione se fallisce. Rispetto al precedente concept ispirato a TRIO, LOOT! usa sequenze, trofei persistenti, ordini pubblici e gettoni indizio. Questo è un confronto funzionale, non una valutazione legale.

## 2. Decisioni consolidate

Sono consolidate dal brief riconciliato: 48 carte; 12 tipologie; 4 copie per tipologia; supporto 2–6; 4 giocatori come configurazione di riferimento; 8 carte iniziali per giocatore; 16 carte coperte sul tavolo; mani ordinate per valore; rivelazioni dal tavolo o dagli estremi delle mani; trofei T/S/P; tre ordini pubblici; vittoria immediata al primo ordine completato; un gettone iniziale; nuovo gettone dopo 2 fallimenti personali consecutivi; massimo 3 gettoni; massimo 1 gettone per turno; indizio prima della prima rivelazione pubblica per osservare privatamente una carta del tavolo.

## 3. Regolamento raccomandato

Le regole qui sotto sono una proposta coerente per il primo prototipo, non ancora definitiva.

### Mazzo e valori

Il mazzo contiene i valori da 1 a 12, con 4 copie di ciascun valore. Il simbolo dell'oggetto identifica il valore. Le copie sono indistinguibili ai fini dei trofei.

### Preparazione a 4 giocatori

Si mescolano 48 carte. Ogni giocatore riceve 8 carte private, ordinate dal valore più basso al più alto da sinistra a destra. Le restanti 16 carte formano una griglia coperta 4×4 al centro. Ogni giocatore parte senza trofei, con 1 gettone indizio e contatore fallimenti a 0. Il primo giocatore è scelto casualmente.

### Informazioni

Ogni giocatore vede i valori della propria mano. Gli avversari vedono solo numero, posizione e dorso delle carte. Le carte del tavolo sono coperte. Una carta rivelata pubblicamente è visibile a tutti fino alla conclusione del turno. Una carta osservata tramite indizio è privata e visibile solo al giocatore che l'ha osservata.

### Turno

1. Il giocatore può spendere al massimo un gettone indizio prima della prima rivelazione pubblica del proprio turno. Sceglie una carta del tavolo, la guarda privatamente e la ricolloca coperta; l'uso assegna il reset del contatore dei fallimenti consecutivi.
2. Sceglie una combinazione obiettivo: tris/poker di un valore oppure sequenza di tre valori consecutivi. L'obiettivo può essere dichiarato dopo la prima carta rivelata, ma non può essere cambiato durante il tentativo.
3. Rivela una prima carta da una posizione del tavolo oppure da un estremo della mano di un giocatore. Per chiarezza del prototipo, entrambi gli estremi sono selezionabili; la propria mano è selezionabile ma non offre informazione nuova.
4. Continua rivelando una carta accessibile alla volta. Per tris/poker le carte devono avere lo stesso valore; per una sequenza devono completare tre valori distinti consecutivi.
5. Se completa una combinazione, assegna il trofeo corrispondente. Se fallisce, il tentativo è fallito, le carte rivelate tornano coperte nelle posizioni originali e il turno termina.

La proposta iniziale consente di rivelare carte da fonti miste durante lo stesso tentativo. Un'alternativa più semplice, da valutare, è obbligare a usare una sola fonte (solo tavolo o solo mani) dopo la prima rivelazione.

### Combinazioni

- Tris: tre carte dello stesso valore. Il giocatore conquista T e rimuove le carte in una pila trofei.
- Poker: dopo aver completato un tris, il giocatore può rischiare una quarta carta dello stesso valore. Se è corretta, rimuove le quattro carte e conquista P, senza conquistare anche T. Se è errata, perde il tentativo; tutte le carte tornano coperte.
- Sequenza: tre valori distinti consecutivi, per esempio 4-5-6. L'ordine di rivelazione non conta. Una sequenza completa assegna S e rimuove le tre carte.

Una carta può appartenere a una sola combinazione e viene rimossa solo quando il trofeo è assegnato. In un turno si completa una sola combinazione.

### Fallimenti e gettoni

Un turno senza combinazione completa incrementa il contatore personale dei fallimenti consecutivi. Un turno con combinazione completata lo azzera. Dopo il secondo fallimento consecutivo si aggiunge un gettone, fino a 3, e il contatore si azzera dopo l'assegnazione. Si può usare al massimo un gettone per turno; il gettone viene consumato anche se l'informazione non porta a una combinazione.

### Royal Orders: fine e vittoria

Ogni partita pubblica tre ordini, uno per famiglia Merchant, Explorer e Noble. Il primo giocatore che completa almeno un ordine vince immediatamente. Non esistono target a punti, round finale o spareggi. I trofei sono permanenti e possono concorrere a più ordini; gli ordini non vengono consumati.

Se non sono più disponibili combinazioni legalmente accessibili, la partita può entrare in stallo. La gestione richiede una strategia di ricircolo approvata; la soglia storica “almeno 3 carte” non è una dimostrazione e non è più una condizione di vittoria.

## 4. Alternative non approvate e storia della 00.1

Le alternative sottostanti appartengono alla proposta a punti della milestone 00.1. Sono preservate per la storia delle decisioni, ma non sono regole attive.

### Distribuzione per 2–6 giocatori

Alternativa A raccomandata per il prototipo: 2 giocatori con 10 carte a testa e 28 sul tavolo; 3 con 10 e 18; 4 con 8 e 16; 5 con 6 e 18; 6 con 5 e 18. Mantiene sempre 48 carte, ma cambia densità e durata.

Alternativa B: mantenere 8 carte a testa e ridurre il tavolo al crescere dei giocatori. È più semplice da spiegare, ma lascia poca informazione condivisa a 6 giocatori.

Alternativa C: mazzi o copie differenti per numero di giocatori. Offre miglior bilanciamento, ma aumenta contenuti e complessità.

### Ripristino dopo fallimento

A: ripristinare tutte le carte nelle posizioni originali, raccomandato per memoria e semplicità.

B: rimescolare le carte fallite. Aumenta la fortuna e rende meno affidabile la memoria.

C: lasciare le carte scoperte per un turno. Riduce la frustrazione ma indebolisce la deduzione.

### Fine partita — superata

A: target 10 e round finale, raccomandato nella 00.1 e ora superato.
B: The Royal Orders e vittoria immediata, adottato come nuova direzione.

B: esaurimento del tavolo, più prevedibile ma potenzialmente lungo.

C: numero fisso di round, facile da bilanciare ma meno organico.

## 5. Ambiguità da risolvere prima del motore

- Se un giocatore rivela una carta che completa più combinazioni possibili, deve dichiarare l'obiettivo prima o scegliere a posteriori?
- La sequenza può usare duplicati dello stesso valore? La proposta dice no.
- Durante il rischio poker, la quarta carta deve provenire dalla stessa fonte o da qualsiasi posizione accessibile?
- Le carte della mano rimosse dal centro della sequenza vengono ricompattate o lasciano una posizione vuota?
- Un giocatore può usare una carta nota privatamente tramite indizio come prima carta senza rivelarla pubblicamente? La proposta dice no: l'indizio informa, non prenota.
- In caso di tavolo senza combinazioni realizzabili, la salvaguardia deve forzare la fine o consentire un nuovo rimescolamento?

## 6. Stato della proposta

Il regolamento riconciliato è pronto per review, ma catalogo, ricircolo e criteri qualitativi non sono approvati. Nessuna regola deve essere implementata prima del checkpoint umano.
