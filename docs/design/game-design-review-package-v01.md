# LOOT! — Human Design Review Package v0.1 — storico

> Questo package documenta la proposta 00.1 a punti. È conservato per la storia delle decisioni; il review package attivo della 00.1.1 è [royal-orders-human-review-v01.md](royal-orders-human-review-v01.md).

## Scopo e stato

Questo documento è il pacchetto autosufficiente per la revisione umana della milestone 00.1. Raccoglie le informazioni funzionali prodotte nella milestone senza richiedere la consultazione di altri file.

Stato: **PENDING HUMAN APPROVAL**. Le decisioni consolidate sono separate dalle raccomandazioni ancora da approvare. Nessuna regola qui descritta autorizza l'implementazione della milestone 00.2.

## Convenzioni

- **Consolidato**: decisione già presente nel brief approvato della milestone 00.1.
- **Raccomandazione**: proposta coerente preparata per il primo prototipo, ma non approvata.
- **Aperto**: il proprietario deve scegliere tra alternative o confermare la raccomandazione.

## 1. Visione e caratteristiche distintive

LOOT! è un gioco di carte fantasy 2D con visuale dall'alto in cui i giocatori costruiscono combinazioni usando memoria, deduzione, strategia e gestione del rischio. Il tavolo è un bottino condiviso: ogni carta osservata può aiutare tutti, ma solo chi completa la combinazione incassa i punti.

L'esperienza desiderata è facile da imparare e interessante da padroneggiare: guardare, ricordare, scegliere una carta accessibile e decidere quando fermarsi. La memoria e la deduzione sono centrali; la strategia riguarda accessibilità, punteggio e rischio; la fortuna iniziale deve contare meno delle informazioni raccolte nel medio periodo.

Il tratto distintivo è il rischio esplicito dopo un tris: incassare 3 punti oppure esporre una quarta carta per cercare 5 punti, perdendo la combinazione se il rischio fallisce. Rispetto ai giochi di riferimento ispirati a Trio, LOOT! aggiunge sequenze, punteggio cumulativo, gettoni indizio e una scelta rischio/ricompensa più visibile.

Target: giocatori casual e mid-core dai 12 anni in su. Durata obiettivo, da verificare: 10–20 minuti in 4 giocatori, 8–15 in 2–3, 15–25 in 5–6.

## 2. Decisioni consolidate

Il brief consolida queste decisioni: 48 carte; 12 tipologie di oggetti; 4 copie per tipologia; 4 giocatori come configurazione di riferimento; 8 carte iniziali per giocatore; 16 carte coperte sul tavolo; mani ordinate per valore; rivelazioni dal tavolo o dagli estremi delle mani; tris da 3 punti; poker da 5 punti; sequenza di 3 valori consecutivi da 2 punti; obiettivo iniziale di almeno 10 punti; un gettone indizio iniziale; un nuovo gettone dopo 2 turni personali falliti consecutivamente; massimo 3 gettoni accumulabili; massimo un gettone utilizzabile per turno; indizio utilizzabile prima della prima rivelazione pubblica per osservare privatamente una carta coperta sul tavolo.

Questi elementi non sono oggetto di scelta in questo pacchetto, salvo le precisazioni operative esplicitamente marcate come raccomandazioni.

## 3. Regolamento preliminare raccomandato

### 3.1 Composizione del mazzo

Il mazzo contiene i valori da 1 a 12, con 4 copie di ciascun valore, per un totale di 48 carte. Il simbolo dell'oggetto identifica il valore; le copie sono indistinguibili ai fini del punteggio.

### 3.2 Distribuzione proposta

La configurazione di riferimento consolidata è quella a 4 giocatori. Per gli altri numeri di giocatori, la tabella seguente è la raccomandazione A della milestone 00.1 e resta da approvare.

| Giocatori | Carte in mano per giocatore | Carte sul tavolo | Totale distribuito | Stato |
|---:|---:|---:|---:|---|
| 2 | 10 | 28 | 48 | Raccomandazione |
| 3 | 10 | 18 | 48 | Raccomandazione |
| 4 | 8 | 16 | 48 | Consolidato come riferimento |
| 5 | 6 | 18 | 48 | Raccomandazione |
| 6 | 5 | 18 | 48 | Raccomandazione |

Alternative considerate: mantenere 8 carte a testa e ridurre il tavolo al crescere dei giocatori; usare mazzi o copie differenti per numero di giocatori. La prima semplifica la spiegazione ma lascia poca informazione condivisa a 6 giocatori; la seconda può bilanciare meglio ma aumenta contenuti e complessità.

### 3.3 Preparazione della partita

1. Mescolare le 48 carte.
2. Distribuire le carte private secondo la tabella. Nella configurazione a 4, ogni giocatore riceve 8 carte.
3. Ordinare ogni mano dal valore più basso al più alto, da sinistra a destra.
4. Disporre le carte restanti coperte al centro. Nella configurazione a 4, formano una griglia 4×4.
5. Impostare ogni giocatore a 0 punti, 1 gettone indizio e contatore personale dei fallimenti a 0.
6. Scegliere casualmente il primo giocatore.

### 3.4 Informazioni pubbliche e private

Ogni giocatore vede i valori della propria mano. Gli avversari vedono solo numero, posizione e dorso delle carte. Le carte del tavolo sono coperte. Una carta rivelata pubblicamente è visibile a tutti fino alla conclusione del turno. Una carta osservata tramite indizio è visibile solo al giocatore che l'ha osservata e viene ricoperta.

### 3.5 Flusso completo del turno

1. **Indizio opzionale**: prima della prima rivelazione pubblica del match, il giocatore può spendere al massimo un gettone per osservare privatamente una carta coperta del tavolo e ricoprirla.
2. **Obiettivo**: scegliere tris/poker di un valore oppure sequenza di tre valori consecutivi. Nella raccomandazione l'obiettivo può essere dichiarato dopo la prima carta rivelata, ma non può cambiare durante il tentativo.
3. **Prima rivelazione**: scegliere una posizione del tavolo oppure un estremo della mano di un giocatore.
4. **Rivelazioni successive**: rivelare una carta accessibile alla volta. Per tris/poker le carte devono avere lo stesso valore; per una sequenza devono completare tre valori distinti consecutivi.
5. **Esito**: se la combinazione è completata, applicare il punteggio. Se il tentativo fallisce, ricoprire le carte rivelate nelle posizioni originali e terminare il turno.
6. **Contatore**: un turno senza combinazione completa incrementa i fallimenti consecutivi; un turno con combinazione completata li azzera. Dopo il secondo fallimento consecutivo si aggiunge un gettone, fino al massimo di 3.
7. **Passaggio**: il turno passa al giocatore successivo.

La proposta iniziale consente fonti miste durante lo stesso tentativo. L'alternativa fonte unica è ancora aperta.

### 3.6 Fonti di rivelazione consentite

- Una posizione coperta del tavolo.
- L'estremo sinistro o destro della mano di un giocatore.
- La propria mano è selezionabile, ma non offre informazione nuova al proprietario.

L'indizio non è una rivelazione pubblica, non prenota la carta e non consente di segnare una combinazione senza una successiva rivelazione pubblica.

### 3.7 Carte rivelate e fallimenti

Durante il turno le carte pubblicamente rivelate restano visibili a tutti. Se il tentativo fallisce, tutte le carte del tentativo tornano coperte nelle posizioni originali. L'alternativa di rimescolare le carte fallite o lasciarle scoperte per un turno non è raccomandata per il primo prototipo.

Una carta viene rimossa dalla posizione e messa nella pila bottino del giocatore solo quando il punteggio della combinazione è assegnato. Una carta può appartenere a una sola combinazione; in un turno si segna una sola combinazione.

### 3.8 Tris

Un tris è composto da tre carte dello stesso valore. Completato il tris, il giocatore può incassare 3 punti e rimuovere le tre carte nella propria pila bottino. Il tris è il punto decisionale che abilita la scelta di rischio per il poker.

### 3.9 Poker e meccanica di rischio

Dopo aver completato un tris, il giocatore può incassare 3 punti oppure rischiare una quarta carta dello stesso valore. Se la quarta carta è corretta, rimuove le quattro carte e incassa 5 punti. Se è errata, perde il tris, non segna punti e tutte le carte del tentativo tornano coperte.

La fonte della quarta carta, come la possibilità di cambiare fonte durante il tentativo, è ancora da approvare; la raccomandazione generale è usare qualsiasi posizione accessibile.

### 3.10 Sequenze

Una sequenza è composta da tre valori distinti consecutivi, per esempio 4-5-6. L'ordine di rivelazione non conta. Una sequenza completa vale 2 punti e le tre carte vengono rimosse nella pila bottino. Duplicati dello stesso valore non sono validi nella raccomandazione.

### 3.11 Gettoni indizio

Ogni giocatore inizia con 1 gettone. Un nuovo gettone si ottiene dopo 2 turni personali falliti consecutivamente, fino a un massimo di 3. Si può usare al massimo 1 gettone per turno e solo prima della prima rivelazione pubblica del match. L'indizio permette di guardare privatamente una carta coperta del tavolo, poi ricoprirla. Il gettone viene consumato anche se l'informazione non porta a una combinazione.

### 3.12 Punteggio e vittoria

- Tris: 3 punti.
- Poker: 5 punti.
- Sequenza di tre valori consecutivi: 2 punti.
- Obiettivo iniziale: almeno 10 punti.

Quando un giocatore raggiunge almeno 10 punti, si completa il round corrente affinché tutti abbiano lo stesso numero di turni. Vince chi ha più punti.

### 3.13 Pareggi, stalli ed esaurimento

In caso di parità, la raccomandazione è: più carte nella pila bottino; se persiste, il giocatore che ha ottenuto per primo il punteggio più alto; se persiste ancora, pareggio.

Se non sono più disponibili almeno 3 carte per una combinazione, la raccomandazione è completare il round e applicare gli spareggi. È una salvaguardia preliminare contro lo stallo e non è stata validata da simulazioni. L'alternativa è terminare per esaurimento del tavolo o usare un numero fisso di round.

## 4. Esempi dettagliati

### Esempio A — Turno con combinazione di sequenza

Stato iniziale: Alice ha `[2, 4, 7, 7, 9, 10, 11, 12]`; sul tavolo sono presenti un 3 coperto e un 8 coperto. Nessuna carta è ancora stata rivelata pubblicamente nel match.

Alice cerca la sequenza 2-3-4. Rivela il 3 dal tavolo, poi l'estremo sinistro della propria mano, che è 2, quindi l'estremo successivo accessibile, che è 4. Completa la sequenza, rimuove le tre carte, segna 2 punti e azzera il contatore fallimenti. Il 3 è diventato informazione pubblica durante il turno; i valori della mano erano già privati di Alice.

### Esempio B — Tris e incasso sicuro

Stato iniziale: Bruno ha 4 punti, 1 gettone e un 6 nella propria mano. Ha osservato in precedenza che due estremi avversari possono fornire un 6.

Bruno dichiara tris di 6, rivela il proprio 6, l'estremo della mano di Carla e l'estremo della mano di Diego. Le tre carte sono 6. Bruno non rischia la quarta carta: rimuove il tris, sale a 7 punti e azzera i fallimenti. La quarta copia resta nella posizione originale.

### Esempio C — Indizio e rischio poker

Stato iniziale: Carla ha 8 punti, 1 gettone e contatore fallimenti a 0. Non è ancora avvenuta una rivelazione pubblica.

Carla spende il gettone, osserva privatamente una carta del tavolo e vede un 9, poi la ricopre. Dichiara tris di 9, rivela il 9 della propria mano, la carta del tavolo osservata e un estremo avversario che è un altro 9. Può incassare 3 punti e arrivare a 11, oppure rischiare la quarta carta. Sceglie il rischio, ma la quarta carta è un 2: il tentativo fallisce, il tris torna coperto, Carla non segna e il contatore diventa 1.

## 5. Analisi preliminare del bilanciamento

Questa analisi è qualitativa e non dimostra che il gioco sia bilanciato.

- **Fortuna**: la distribuzione casuale decide le posizioni; memoria e deduzione dovrebbero ridurne l'impatto. Il rischio poker introduce varianza deliberata.
- **Primo giocatore**: può ottenere informazioni e rimozioni prima degli altri. Il round finale dopo il target 10 riduce ma non elimina il vantaggio.
- **Strategie dominanti**: incassare sempre il tris, usare l'indizio su posizioni altamente accessibili, ignorare le sequenze se il tris è troppo efficiente, cercare sempre la propria mano.
- **Durata/stallo**: la rimozione riduce il pool; la soglia “meno di 3 carte utili” è solo una salvaguardia iniziale.
- **Valori configurabili**: target 10; tris 3; poker 5; lunghezza sequenza 3; sequenza 2; indizi iniziali 1; massimo 3; 2 fallimenti per ottenere un gettone; massimo 1 gettone per turno.

La validazione futura deve simulare ordini di turno e distribuzioni 2–6, misurare vittorie/durata/punteggi/indizi/rischi, cercare strategie oltre il 60% di vittorie in condizioni paritarie e verificare i risultati con playtest. Nessun parametro è dichiarato bilanciato.

## 6. Matrice decisionale completa

Ogni voce seguente è una decisione da approvare. Gli identificativi sono univoci per questo pacchetto.

### D-001 — Numero di giocatori

- Problema: decidere se il gioco deve supportare 2–6 nella prima specifica o solo 4 nel prototipo.
- Alternative: supporto 2–6; solo 4 nel prototipo.
- Vantaggi/svantaggi: 2–6 amplia l'accessibilità ma richiede tuning; solo 4 semplifica test e bilanciamento ma rimanda lo scaling.
- Raccomandazione: prototipo a 4, scaling 2–6 documentato.
- Motivazione: 4 è la configurazione di riferimento consolidata e permette di verificare il loop senza moltiplicare i casi.
- Esempio: una partita a 4 usa 8 carte per giocatore e 16 sul tavolo.
- Impatto: cambia densità informativa, durata e vantaggio del primo giocatore.
- Stato: **PENDING HUMAN APPROVAL**.

### D-002 — Distribuzione per numero di giocatori

- Problema: distribuire tutte le 48 carte mantenendo un tavolo utile.
- Alternative: A, 10/28 per 2, 10/18 per 3, 8/16 per 4, 6/18 per 5, 5/18 per 6; B, 8 carte fisse e tavolo ridotto; C, mazzi/copie differenti.
- Vantaggi/svantaggi: A usa sempre 48 e scala; B è semplice ma povera di informazione a 6; C può bilanciare meglio ma aumenta complessità.
- Raccomandazione: A.
- Motivazione: conserva il mazzo completo e una superficie condivisa sufficiente.
- Esempio: a 5 giocatori, 5×6 carte in mano più 18 sul tavolo.
- Impatto: modifica probabilità di accesso, memoria e durata.
- Stato: **PENDING HUMAN APPROVAL**.

### D-003 — Fonti di rivelazione

- Problema: decidere se un tentativo può combinare tavolo e mani.
- Alternative: fonti miste; una sola fonte dopo la prima rivelazione.
- Vantaggi/svantaggi: fonti miste sono più strategiche ma più potenti; fonte unica è più semplice ma meno flessibile.
- Raccomandazione: fonti miste, con test dedicati.
- Motivazione: aumenta le decisioni senza aggiungere una nuova azione.
- Esempio: 3 dal tavolo, poi 2 e 4 dagli estremi della mano.
- Impatto: influenza interazione, potere della memoria e accessibilità delle combo.
- Stato: **PENDING HUMAN APPROVAL**.

### D-004 — Valore e uso del tris

- Problema: definire la ricompensa del tris.
- Alternative: 3 punti; varianti di punteggio.
- Vantaggi/svantaggi: 3 è chiaro e coerente col brief; varianti potrebbero bilanciare ma cambiano una decisione consolidata.
- Raccomandazione: tris da 3 punti.
- Motivazione: è il valore consolidato e offre la scelta di incassare o rischiare.
- Esempio: tre 6 rimossi danno 3 punti.
- Impatto: determina la frequenza con cui il target 10 viene raggiunto.
- Stato: **PENDING HUMAN APPROVAL** per la procedura operativa; valore consolidato.

### D-005 — Poker e rischio

- Problema: decidere come ottenere il poker e cosa accade se il rischio fallisce.
- Alternative: rischio dopo tris; poker diretto; conseguenza di fallimento completa o conservazione del tris.
- Vantaggi/svantaggi: il rischio dopo tris è leggibile ma severo; il poker diretto è più semplice ma riduce la tensione; conservare il tris riduce il rischio.
- Raccomandazione: dopo un tris, 3 punti sicuri oppure quarta carta per 5; se errata, nessun punto e ripristino completo.
- Motivazione: rende concreta la scelta rischio/ricompensa prevista dal brief.
- Esempio: tre 9 corretti, quarta carta 2, tris perso.
- Impatto: controlla varianza, durata e decisioni ad alta tensione.
- Stato: **PENDING HUMAN APPROVAL** per la procedura operativa; poker da 5 consolidato.

### D-006 — Validazione delle sequenze

- Problema: stabilire quali carte formano una sequenza.
- Alternative: 3 valori distinti consecutivi; consentire duplicati.
- Vantaggi/svantaggi: valori distinti sono chiari; duplicati aumentano opportunità ma indeboliscono la definizione.
- Raccomandazione: tre valori distinti consecutivi, ordine irrilevante, 2 punti.
- Motivazione: mantiene la combinazione semplice e coerente con la proposta esistente.
- Esempio: 4-5-6 è valido; 4-4-5 non lo è.
- Impatto: determina il peso relativo della strategia di sequenza.
- Stato: **PENDING HUMAN APPROVAL** per la validazione; punteggio/lunghezza sono consolidati.

### D-007 — Ripristino dopo fallimento

- Problema: gestire le carte rivelate quando una combinazione fallisce.
- Alternative: ripristinare; rimescolare; lasciarle scoperte per un turno.
- Vantaggi/svantaggi: ripristinare preserva memoria e semplicità; rimescolare aumenta fortuna; lasciare scoperto riduce frustrazione ma indebolisce deduzione.
- Raccomandazione: ripristinare nelle posizioni originali.
- Motivazione: valorizza il ricordo delle posizioni e limita la casualità aggiuntiva.
- Esempio: un 2-3-8 fallito torna coperto nelle tre posizioni d'origine.
- Impatto: influenza qualità della memoria e rischio di stallo.
- Stato: **PENDING HUMAN APPROVAL**.

### D-008 — Timing e potere dell'indizio

- Problema: definire quando e come usare l'indizio.
- Alternative: solo prima della prima rivelazione pubblica; utilizzabile sempre.
- Vantaggi/svantaggi: il vincolo conserva il valore della prima informazione; uso sempre disponibile è più flessibile ma più potente.
- Raccomandazione: solo prima della prima rivelazione pubblica, una carta del tavolo, privata e ricoperta.
- Motivazione: è la regola consolidata e limita l'abuso.
- Esempio: Carla guarda un 9, lo ricopre e deve poi rivelarlo pubblicamente per usarlo.
- Impatto: modifica apertura della partita e valore dei gettoni.
- Stato: **PENDING HUMAN APPROVAL** per la procedura operativa; vincoli base consolidati.

### D-009 — Condizione di fine partita

- Problema: stabilire quando termina la partita.
- Alternative: target 10 con round finale; esaurimento del tavolo; numero fisso di round.
- Vantaggi/svantaggi: target 10 è leggibile; esaurimento è prevedibile ma potenzialmente lungo; round fissi sono facili da bilanciare ma meno organici.
- Raccomandazione: target 10, completamento del round corrente.
- Motivazione: usa l'obiettivo consolidato e limita il vantaggio di chi gioca per primo.
- Esempio: se Alice arriva a 10 nel suo turno, gli altri completano il round.
- Impatto: cambia durata, tensione finale e possibilità di rimonta.
- Stato: **PENDING HUMAN APPROVAL**.

### D-010 — Gestione dei pareggi

- Problema: scegliere spareggi deterministici.
- Alternative: più bottino; primo a raggiungere il target; pareggio immediato.
- Vantaggi/svantaggi: bottino premia le carte segnate; velocità premia l'iniziativa; pareggio è semplice ma meno risolutivo.
- Raccomandazione: più carte nel bottino, poi primo punteggio più alto, poi pareggio.
- Motivazione: usa informazioni già presenti nella partita senza nuove regole di combattimento.
- Esempio: 10-10, ma 4 carte bottino contro 3: vince il primo giocatore.
- Impatto: valorizza incassi e velocità, potenzialmente il primo giocatore.
- Stato: **PENDING HUMAN APPROVAL**.

### D-011 — Rimozione delle carte

- Problema: decidere dove vanno le carte delle combo riuscite.
- Alternative: pila bottino del giocatore; scarto comune; reinserimento.
- Vantaggi/svantaggi: bottino rende il punteggio tangibile; scarto comune riduce vantaggi dello spareggio; reinserimento prolunga la partita.
- Raccomandazione: pila bottino del giocatore.
- Motivazione: collega punteggio, spareggio e perdita progressiva di carte.
- Esempio: un tris completato lascia il tavolo e viene contato nel bottino.
- Impatto: modifica disponibilità futura e rischio di esaurimento.
- Stato: **PENDING HUMAN APPROVAL**.

### D-012 — Scala dei valori

- Problema: definire la relazione tra valori per le sequenze.
- Alternative: valori lineari 1–12; valori pesati.
- Vantaggi/svantaggi: scala lineare è semplice; valori pesati possono bilanciare ma richiedono contenuti e spiegazioni.
- Raccomandazione: 1–12 lineare.
- Motivazione: mantiene leggibilità immediata e nessuna regola nascosta.
- Esempio: 10-11-12 è valido; 12-1-2 non è automaticamente valido.
- Impatto: influenza frequenza delle sequenze ai bordi.
- Stato: **PENDING HUMAN APPROVAL**.

### D-013 — Momento della dichiarazione dell'obiettivo

- Problema: decidere se l'obiettivo è dichiarato prima o dopo la prima carta.
- Alternative: prima della prima rivelazione; dopo la prima rivelazione ma prima di continuare.
- Vantaggi/svantaggi: prima è più leggibile e impegnativa; dopo riduce dichiarazioni inutili ma dà più flessibilità.
- Raccomandazione: dopo la prima rivelazione, senza possibilità di cambiare in seguito.
- Motivazione: evita di dover dichiarare una combo prima di avere informazione pubblica.
- Esempio: una prima carta 6 consente di dichiarare tris di 6, non sequenza 5-6-7 dopo una seconda carta.
- Impatto: cambia informazione, bluff e rischio di dichiarazioni opportunistiche.
- Stato: **PENDING HUMAN APPROVAL**.

### D-014 — Duplicati nelle sequenze

- Problema: stabilire se una sequenza può contenere copie dello stesso valore.
- Alternative: solo valori distinti; duplicati ammessi se l'insieme contiene tre valori consecutivi.
- Vantaggi/svantaggi: distinti mantiene la categoria intuitiva; duplicati aumentano combo ma possono sovrapporsi al tris.
- Raccomandazione: valori distinti.
- Motivazione: separa chiaramente sequenza e tris.
- Esempio: 4-5-6 sì; 4-4-5 no.
- Impatto: cambia il valore delle copie e la frequenza di segnatura.
- Stato: **PENDING HUMAN APPROVAL**.

### D-015 — Fonte della quarta carta del poker

- Problema: limitare o meno la fonte durante il rischio.
- Alternative: qualsiasi posizione accessibile; stessa fonte usata nel tris.
- Vantaggi/svantaggi: qualsiasi fonte è più flessibile; stessa fonte rende il rischio più leggibile ma può essere troppo restrittiva.
- Raccomandazione: qualsiasi posizione accessibile, coerente con fonti miste.
- Motivazione: mantiene un solo modello di accessibilità nel turno.
- Esempio: dopo tre 6 misti, la quarta può essere un estremo o una carta del tavolo.
- Impatto: influenza probabilità di poker e forza del rischio.
- Stato: **PENDING HUMAN APPROVAL**.

### D-016 — Ricompattazione delle mani

- Problema: gestire il vuoto quando una carta della mano viene rimossa per una combo riuscita.
- Alternative: ricompattare la mano; lasciare una posizione vuota.
- Vantaggi/svantaggi: ricompattare mantiene sempre due estremi; vuoto conserva coordinate ma complica accessibilità.
- Raccomandazione: non definita nella milestone 00.1; sottoporre a scelta durante l'approvazione.
- Motivazione: il documento esistente identifica esplicitamente l'ambiguità e non la risolve.
- Esempio: rimosso il 2 dall'estremo, resta da decidere se il 4 diventa il nuovo estremo.
- Impatto: cambia accesso alle mani e durata delle possibilità di rivelazione.
- Stato: **PENDING HUMAN APPROVAL**.

### D-017 — Uso di una carta vista con indizio

- Problema: stabilire se la conoscenza privata permette di “prenotare” la carta.
- Alternative: l'indizio informa ma richiede rivelazione pubblica; usare la carta privatamente come parte della combo.
- Vantaggi/svantaggi: prima preserva informazione condivisa e rischio; seconda rende l'indizio più forte ma può ridurre la memoria pubblica.
- Raccomandazione: l'indizio informa soltanto; la carta deve essere rivelata pubblicamente.
- Motivazione: mantiene la distinzione tra informazione privata e punteggio pubblico.
- Esempio: vedere un 9 non conta come primo 9 finché non viene rivelato.
- Impatto: determina il potere reale del gettone.
- Stato: **PENDING HUMAN APPROVAL**.

### D-018 — Gestione di nessuna combo disponibile

- Problema: evitare uno stallo quando non restano almeno 3 carte utili.
- Alternative: chiusura del round e spareggi; rimescolamento; continuare finché il tavolo si esaurisce.
- Vantaggi/svantaggi: chiusura evita partite infinite; rimescolamento aumenta fortuna; continuare può allungare la partita.
- Raccomandazione: completare il round e applicare spareggi quando non sono disponibili almeno 3 carte per una combo.
- Motivazione: è la salvaguardia iniziale meno complessa.
- Esempio: se restano solo due carte utili, si termina dopo il round.
- Impatto: influenza durata, comeback e valore delle carte residue.
- Stato: **PENDING HUMAN APPROVAL**.

### D-019 — Reset del contatore dei fallimenti

- Problema: decidere quando azzerare i fallimenti personali consecutivi.
- Alternative: azzerare dopo ogni combo completata; non azzerare fino all'ottenimento del gettone; reset manuale a fine round.
- Vantaggi/svantaggi: reset dopo successo è leggibile; non resettare accelera i gettoni; reset a fine round è più lento da capire.
- Raccomandazione: azzerare dopo una combo completata.
- Motivazione: premia il successo e rende “consecutivi” immediatamente comprensibile.
- Esempio: fallimento, successo, fallimento = contatore finale 1, non 2.
- Impatto: determina frequenza dei gettoni e recupero dopo un successo.
- Stato: **PENDING HUMAN APPROVAL**.

### D-020 — Gettoni oltre la capienza massima

- Problema: gestire un nuovo premio quando il giocatore ha già 3 gettoni.
- Alternative: non assegnare il gettone; assegnare e scartare l'eccedenza; convertire l'eccedenza in altra ricompensa.
- Vantaggi/svantaggi: non assegnare è semplice e rispetta il limite; scartare rende visibile il premio ma non aggiunge valore; conversione richiede una nuova regola.
- Raccomandazione: non superare il massimo di 3 e non introdurre conversioni.
- Motivazione: evita una nuova valuta e mantiene il limite consolidato.
- Esempio: con 3 gettoni e due fallimenti, il contatore segue la regola ma i gettoni restano 3.
- Impatto: modifica il valore dei fallimenti per giocatori già riforniti.
- Stato: **PENDING HUMAN APPROVAL**.

## 7. Scope del primo prototipo

### Indispensabile

- Configurazione a 4 giocatori.
- Mazzo da 48 carte e setup 8+16.
- Mani ordinate, tavolo coperto e rivelazioni da tavolo/estremi.
- Tris, poker a rischio, sequenze, punteggio e target 10.
- Gettoni indizio e contatore fallimenti.
- Fine partita, round finale e spareggi.
- UI leggibile per turno, carte, punti, rivelazioni e gettoni.

### Successivo

Scaling 2–3 e 5–6, tutorial, accessibilità, localizzazione completa, statistiche, salvataggi e bilanciamento assistito da Simulation Lab.

### Sperimentale

Fonti miste rispetto a fonte unica, varianti di rischio/sequenze/stallo ed eventuali poteri dei personaggi goblin.

### Escluso

Multiplayer online, matchmaking, Steam/GodotSteam, monetizzazione, progressione avanzata, account, servizi esterni e asset grafici definitivi.

## 8. Questioni ancora aperte

Restano da approvare: numero di giocatori iniziale; distribuzione 2–6; fonti miste; procedura operativa del tris; rischio poker e fonte della quarta carta; validazione delle sequenze e duplicati; ripristino; timing e potere dell'indizio; fine partita; pareggi; rimozione; scala valori; momento della dichiarazione; ricompattazione delle mani; uso delle carte viste; gestione dello stallo; reset fallimenti; capienza gettoni.

Restano inoltre aperte, senza proposta regolistica in questo documento: difficoltà dei bot, contenuti bilingue, contratti tecnici, formato ruleset, salvataggi, networking, Steam, strategia GUT/headless, pipeline asset, proprietà intellettuale e disponibilità del nome LOOT!, palette finale, dorso, font, audio e licenze.

## 9. Contraddizioni o tensioni nei documenti esistenti

- `docs/design/game-examples.md` intitola il primo esempio “Turno semplice fallito”, ma il testo descrive il completamento corretto di una sequenza e assegna 2 punti. Questo pacchetto lo riporta come esempio di turno con combinazione; la contraddizione del documento originale non viene modificata né risolta altrove.
- `docs/design/prototype-scope.md` colloca le fonti miste tra le funzioni sperimentali, mentre `docs/design/game-design-document.md` le usa nella raccomandazione iniziale. Il pacchetto mantiene entrambe le informazioni e classifica la scelta come pending.
- Il game design overview storico descrive solo la configurazione 4 giocatori 8+16; la tabella 2–6 è una raccomandazione successiva e non sostituisce la decisione consolidata di usare 4 giocatori come riferimento.

## 10. Decisioni da approvare

Numero di decisioni con stato **PENDING HUMAN APPROVAL**: **20**.

Il proprietario deve approvare o modificare le decisioni D-001–D-020 prima dell'avvio della milestone 00.2. Questo documento non avvia la milestone 00.2.

## Commit suggerito

`docs: consolidate LOOT human design review package (milestone 00.1)`

Nessun commit o push è stato effettuato.
