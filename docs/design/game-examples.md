# LOOT! — Esempi di partita — storia 00.1

> Questi esempi descrivono il precedente sistema a punti e sono conservati come traccia storica. Non sono regole attive dopo la riconciliazione Royal Orders.

Gli esempi usano la configurazione raccomandata a 4 giocatori e illustrano la proposta, non un regolamento già approvato.

## Esempio 1 — Turno semplice fallito

Stato iniziale: Alice ha in mano `[2, 4, 7, 7, 9, 10, 11, 12]`; il tavolo contiene, tra le altre, un 3 coperto e un 8 coperto. Nessuna carta è stata ancora rivelata pubblicamente nel match.

Alice sceglie di cercare una sequenza 2-3-4. Rivela il 3 dal tavolo, poi l'estremo sinistro della propria mano, che è 2. Rivela quindi il successivo estremo accessibile della propria mano, che è 4. Completa la sequenza, rimuove 2-3-4, segna 2 punti e il contatore fallimenti torna a 0.

Questo è un turno semplice ma valido: le carte della mano erano private ad Alice, mentre il 3 è diventato pubblico durante il turno.

## Esempio 2 — Tris valido e incasso sicuro

Stato iniziale: Bruno ha già osservato in precedenza che due estremi avversari mostrano il valore 6 quando scelti. Possiede inoltre un 6 nella propria mano. Ha 1 gettone e 4 punti.

Bruno dichiara di cercare un tris di 6. Rivela il proprio 6, poi l'estremo della mano di Carla e ottiene un 6, quindi l'estremo della mano di Diego e ottiene un altro 6. Il tris è completo. Bruno sceglie di non rischiare il poker: rimuove le tre carte, sale a 7 punti e azzera il contatore fallimenti.

La quarta copia di 6 resta nel suo luogo originale e può essere usata in un turno futuro, se ancora accessibile.

## Esempio 3 — Indizio e rischio poker

Stato iniziale: Carla ha 8 punti, 1 gettone e contatore fallimenti a 0. Non è ancora avvenuta una rivelazione pubblica nel match. Conosce privatamente un 9 nella propria mano e sospetta che due carte del tavolo siano 9.

Carla spende il gettone e guarda una carta del tavolo: è un 9. La ricopre. Nel turno dichiara tris di 9, rivela il 9 della propria mano e la carta del tavolo osservata. Rivela poi un estremo avversario e ottiene il terzo 9.

Carla può incassare il tris per arrivare a 11 punti e mettere al sicuro la vittoria potenziale, oppure rischiare una quarta carta. Sceglie il rischio; la quarta carta è un 2, quindi il tentativo fallisce: il tris torna coperto, Carla non segna, il contatore fallimenti diventa 1 e il turno termina.

L'esempio mostra la tensione centrale: l'indizio aumenta informazione ma non garantisce il punteggio, e il rischio può trasformare un successo in un fallimento completo.

## Contraddizioni individuate

- Se il giocatore può scegliere liberamente qualsiasi estremo, la propria mano è una fonte di informazione quasi certa; l'effetto è intenzionale ma va misurato.
- La rivelazione mista tavolo/mano può essere più forte della rivelazione da una sola fonte; questa è una decisione ancora aperta.
- Il target 10 può terminare la partita prima che il poker abbia valore sufficiente; la durata reale va simulata.
