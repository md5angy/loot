# LOOT! — Royal Orders Balance Analysis v0.1

Stato: analisi preliminare, senza simulatore di partite. I risultati teorici non sono probabilità effettive di gioco: durante la partita contano memoria, deduzione, accessibilità, ordine dei turni e scelte di rischio.

## 1. Conteggio delle configurazioni

Il catalogo ha 5 ordini per ciascuna di 3 famiglie: `5×5×5 = 125` configurazioni.

Filtri matematici riproducibili:

- duplicati di firma: 0 nel catalogo v0.1;
- dominanza: 20 configurazioni escluse;
- configurazioni ammissibili dopo i filtri duri: **105**.

Definizione di dominanza: una richiesta A domina B se ogni conteggio di T/S/P in A è minore o uguale a quello di B e almeno un conteggio è strettamente minore. Se entrambe sono nella stessa partita, completare B comporta già il completamento di A; B è quindi una condizione di vittoria ridondante. Questo filtro non dichiara “facile” un ordine: dichiara solo ridondante la coesistenza della coppia.

Configurazioni escluse dal filtro di dominanza: M01+E04+N02, M01+E05+N02, M02+E04+N02, M02+E05+N02, tutti i cinque assetti M03+E02+N01..N05, M03+E04+N02, M03+E05+N02, M04+E04+N02, M04+E05+N02, tutti gli assetti M05+E01+N01, M05+E02+N01, M05+E03+N01, M05+E04+N01..N02, M05+E05+N01..N02.

Non sono stati applicati filtri qualitativi come se fossero dimostrazioni. Squilibrio, durata e inutilità strategica richiedono simulazioni e playtest.

## 2. Matrice delle configurazioni ammissibili

La matrice completa è il prodotto delle righe Merchant e delle colonne Explorer/Noble, con le 20 celle sopra marcate `D` (dominata) e tutte le altre `A` (ammissibile). In forma compatta:

| Merchant | E01 | E02 | E03 | E04 | E05 |
|---|---|---|---|---|---|
| M01 | A A A A A | A A A A A | A A A A A | A D A A A | A D A A A |
| M02 | A A A A A | A A A A A | A A A A A | A D A A A | A D A A A |
| M03 | A D D D D | A D D D D | A A A A A | A D A A A | A D A A A |
| M04 | A A A A A | A A A A A | A A A A A | A D A A A | A D A A A |
| M05 | D A A D D | D D A A A | D D A D D | D A A A A | D D A A A |

In ogni cella i cinque simboli sono, nell'ordine, N01, N02, N03, N04, N05. Questa è una matrice di ammissibilità matematica, non una graduatoria.

## 3. Disponibilità teorica

Per un valore specifico, con `n` carte osservate senza reinserimento:

`P(tris dello specifico valore) = Σ[k=3..4] C(4,k) C(44,n-k) / C(48,n)`

`P(poker dello specifico valore) = C(44,n-4) / C(48,n)`

Per una finestra di sequenza specifica (tre valori consecutivi distinti):

`P(S) = [C(48,n)-3C(44,n)+3C(40,n)-C(36,n)] / C(48,n)`.

Risultati attesi per campioni casuali:

| Carte nel campione | Tris attesi tra 12 valori | Poker attesi | Finestre S complete attese tra le 10 |
|---:|---:|---:|---:|
| 8 | 0,142 | 0,004 | 1,222 |
| 16 | 1,217 | 0,112 | 5,260 |
| 28 | 5,303 | 1,263 | 9,263 |

Questi valori spiegano perché una sequenza può apparire spesso in un grande pool casuale mentre il poker resta raro. Non dicono quale combinazione sia legalmente accessibile da una mano ordinata e da estremi pubblici.

## 4. Rischi di bilanciamento

- **P è raro ma molto concentrato**: il rischio poker può essere decisivo, soprattutto per ordini con P+T o PP.
- **S può diventare il percorso dominante** se il tavolo centrale conserva molte finestre consecutive.
- **T può essere il trofeo di base** e rendere M01/M04 troppo affidabili se la rimozione non frammenta il pool.
- **Ordini con 4 trofei** possono essere troppo lenti se i trofei sono assegnati uno per turno.
- **L'ordine del primo giocatore** resta un rischio, anche senza punteggio, perché una conquista chiude la partita.
- **I trofei concorrenti** aumentano il valore delle combinazioni già conquistate e possono creare corse non leggibili.

## 5. Piano di validazione successivo

Prima di approvare il catalogo servono simulazioni seedate per 2–6 giocatori, strategie bot basate solo su informazioni pubbliche/possibili, metriche di raggiungibilità per ordine, frequenza di stallo, durata, vantaggio del primo giocatore e percentuale di vittorie per famiglia. Nessuna soglia numerica viene dichiarata già approvata.
