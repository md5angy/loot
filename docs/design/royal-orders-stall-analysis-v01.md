# LOOT! — Royal Orders Stall Analysis v0.1

Stato: analisi e proposte, non decisione definitiva.

## 1. Stallo e terminazione

Uno stallo può essere di due tipi distinti:

- **nessuna combinazione residua**: nel contenuto ancora in gioco non esiste tris, poker o finestra S completabile;
- **nessuna combinazione legalmente accessibile**: una combinazione esiste nel contenuto, ma non può essere raggiunta dagli estremi delle mani, dalle carte centrali e dalle regole di turno.

La semplice presenza di tre carte compatibili nel mazzo non dimostra accessibilità. La memoria e la deduzione rendono inoltre le probabilità condizionate allo storico della partita. Non è quindi corretto dichiarare il gioco privo di stalli senza un'invariante o una simulazione esaustiva dello spazio degli stati.

La vittoria per Royal Orders è immediata quando un ordine è completato. Se nessun ordine è completabile e non esiste una mossa legale che cambi lo stato, serve una politica di ricircolo o una terminazione di sicurezza; il catalogo non deve lasciare una partita infinita.

## 2. Consumo e frammentazione

Con quattro copie per valore, un poker consuma l'intero valore e un tris ne lascia una copia. Le sequenze consumano valori differenti e possono separare le copie residue in modo asimmetrico. Una conquista di S può quindi ridurre la probabilità futura di T/P per i suoi valori; l'effetto non è sempre monotono perché rimuovere carte può anche rendere più leggibili gli estremi.

Il rischio poker è particolarmente sensibile al consumo: dopo una sequenza che usa una copia di un valore, il poker di quel valore richiede ancora quattro copie residue, impossibile se ne sono state rimosse due o più. Questa dipendenza deve essere osservata nelle simulazioni, non sostituita da probabilità casuali iniziali.

## 3. Strategie di ricircolo o prevenzione

| Strategia | Memoria | Equità | Semplicità | Determinismo | Effort | Prevenzione stallo |
|---|---|---|---|---|---|---|
| A. Riserva comune con ricircolo controllato | Media: nuove posizioni da ricordare | Buona se il ricircolo è pubblico | Media | Alta con coda e seed | Medio | Risolve stalli strutturali |
| B. Ricomporre solo quando nessun ordine è raggiungibile | Alta: si conserva lo storico fino all'emergenza | Buona, ma il momento può favorire il giocatore attivo | Media | Alta | Medio/alto | Risolve stalli senza alterare partite vive |
| C. Prevenzione per soglia e riserva tampone | Alta: più informazioni persistono | Da verificare: può proteggere troppo chi è indietro | Bassa/media | Alta | Alto | Riduce la probabilità, non prova l'assenza |

### A — Riserva comune con ricircolo controllato

Le carte conquistate confluiscono in una riserva pubblica. Solo quando il sistema rileva che nessun ordine può più essere completato, la riserva viene reinserita con una procedura pubblica e deterministica. I trofei restano invariati. È la proposta più robusta contro il blocco, ma reintroduce carte note e può allungare la partita.

### B — Ricircolo solo allo stallo

Si calcola la raggiungibilità legale usando lo stato pubblico e le informazioni autorizzate. Se è vuota per tutti i giocatori, si reinseriscono le carte conquistate secondo una coda fissa. È più conservativa, ma richiede una definizione rigorosa di “raggiungibile” e un controllo costoso.

### C — Riserva tampone preventiva

Una piccola quantità di carte viene trattenuta e resa disponibile solo quando il numero di opzioni legali scende sotto una soglia. Riduce gli stalli con una regola più prevedibile, ma la soglia è un parametro di bilanciamento e può creare incentivi artificiali.

Nessuna strategia è adottata in 00.1.1. In alternativa, una terminazione di sicurezza può dichiarare la partita non conclusa per ordine e restituire un risultato tecnico, ma sarebbe una soluzione di prodotto da approvare esplicitamente.
