# Analisi preliminare del bilanciamento — storia 00.1

> Questo documento conserva l'analisi del sistema a punti, ora superato. L'analisi attiva è [royal-orders-balance-analysis-v01.md](royal-orders-balance-analysis-v01.md).

Questa analisi è qualitativa. Non costituisce evidenza di bilanciamento: servono simulazioni e test con giocatori.

## Fortuna

La casualità iniziale decide dove si trovano le copie, ma le rivelazioni e la memoria dovrebbero ridurne l'impatto. Il rischio poker introduce varianza deliberata. Rischio: il primo giocatore potrebbe beneficiare di un tavolo ancora inesplorato e di più opportunità di scegliere estremi.

## Vantaggio del primo giocatore

Il primo giocatore ha accesso anticipato a informazioni e rimozioni. La proposta di chiudere il round dopo il raggiungimento di 10 riduce il vantaggio rispetto alla chiusura immediata, ma non lo elimina. Da misurare confrontando percentuale di vittorie per ordine di turno.

## Strategie dominanti potenziali

- Incassare sempre il tris può essere superiore al rischio se il target 10 è vicino.
- Usare l'indizio sulla carta con maggior probabilità di essere accessibile potrebbe rendere alcune posizioni obbligate.
- Le sequenze di 2 punti potrebbero essere ignorate se il tris è troppo facile.
- Cercare sempre la propria mano potrebbe ridurre l'interazione e il valore della deduzione.

## Stallo e durata

La rimozione delle combinazioni riduce progressivamente il pool. La salvaguardia “meno di 3 carte utili” è un limite iniziale, non una soluzione provata. Telemetria da raccogliere: turni per partita, fallimenti consecutivi, carte rivelate per punto e percentuale di partite arrivate allo spareggio.

## Valori configurabili iniziali

```text
target_score = 10
triple_score = 3
four_of_a_kind_score = 5
sequence_length = 3
sequence_score = 2
starting_clue_tokens = 1
max_clue_tokens = 3
failures_for_token = 2
max_tokens_per_turn = 1
```

## Piano di validazione

1. Simulare ordini di turno e distribuzioni 2–6.
2. Misurare vittorie, durata, punteggio finale, uso indizi e rischio poker.
3. Cercare strategie che producono oltre il 60% di vittorie in condizioni paritarie.
4. Eseguire playtest con log delle decisioni e questionario sulla leggibilità.
5. Modificare un parametro alla volta e registrare il risultato.

Nessun valore è dichiarato bilanciato in questa milestone.
