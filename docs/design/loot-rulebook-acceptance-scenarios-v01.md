# LOOT! — Rulebook Acceptance Scenarios v0.1

Scenari funzionali Given / When / Then per la futura validazione del Core Game Engine. Non sono test runtime e non implementano il motore.

1. **Setup 2 giocatori** — Given 2 giocatori; When si prepara la partita; Then ciascuno riceve 10 carte e il centro 28.
2. **Setup 3 giocatori** — Given 3 giocatori; When si prepara la partita; Then ciascuno riceve 10 carte e il centro 18.
3. **Setup 4 giocatori** — Given 4 giocatori; When si prepara la partita; Then ciascuno riceve 8 carte e il centro 16.
4. **Setup 5 giocatori** — Given 5 giocatori; When si prepara la partita; Then ciascuno riceve 6 carte e il centro 18.
5. **Setup 6 giocatori** — Given 6 giocatori; When si prepara la partita; Then ciascuno riceve 5 carte e il centro 18.
6. **Ordini deterministici** — Given catalogo, seed e giocatori identici; When si selezionano gli ordini; Then la terna è identica.
7. **Configurazione dominata** — Given M01+E04+N02; When si valida il catalogo; Then la configurazione è esclusa.
8. **Configurazione ammissibile** — Given M01+E01+N01; When si valida il catalogo; Then la configurazione è ammessa.
9. **Conteggio catalogo** — Given il catalogo v0.1; When si enumerano le terne; Then si ottengono 125 totali, 20 dominate e 105 ammissibili.
10. **Tris riuscito** — Given tre 7 accessibili; When il giocatore incassa; Then ottiene T e rimuove le tre carte.
11. **Tris fallito** — Given due 7 e una carta incompatibile; When viene rivelata; Then non si assegna trofeo e si ripristina lo stato.
12. **Sequenza crescente** — Given 4,5 e 6; When sono rivelati; Then si assegna S.
13. **Sequenza non crescente** — Given 6,4 e 5; When sono rivelati; Then si assegna S.
14. **Sequenza al limite basso** — Given 1,2 e 3; When sono rivelati; Then si assegna S.
15. **Sequenza al limite alto** — Given 10,11 e 12; When sono rivelati; Then si assegna S.
16. **Sequenza circolare** — Given 11,12 e 1; When si valuta la combinazione; Then non è una sequenza valida.
17. **Coppia incompatibile** — Given 2 e 8; When viene rivelata la seconda carta; Then il tentativo fallisce immediatamente.
18. **Poker riuscito** — Given un tris di 9 e una quarta copia accessibile; When il giocatore rischia; Then ottiene P e non T.
19. **Poker fallito** — Given un tris di 9 e una quarta carta diversa; When il giocatore rischia; Then non ottiene alcun trofeo.
20. **Incasso volontario** — Given un tris valido; When il giocatore non rischia; Then ottiene T e il turno termina.
21. **Estremi progressivi** — Given una carta rimossa da un estremo; When la mano si ricompatta; Then il nuovo estremo diventa accessibile.
22. **Ripristino fallimento** — Given un tentativo fallito; When il turno termina; Then le carte tornano alle posizioni precedenti.
23. **Memoria pubblica** — Given una carta rivelata durante un fallimento; When viene ricoperta; Then l'informazione resta nella memoria dei giocatori.
24. **Ricompattazione mani** — Given rimozioni da due mani; When la conquista termina; Then entrambe restano ordinate e ricompattate.
25. **Mano con una carta** — Given una mano con una sola carta; When si verifica l'accessibilità; Then esiste un solo estremo.
26. **Mano vuota** — Given una mano vuota; When si verifica l'accessibilità; Then non esiste alcun estremo selezionabile.
27. **Centro vuoto** — Given una posizione centrale liberata; When prosegue la partita; Then resta vuota fino a Royal Reset.
28. **Indizio iniziale** — Given un giocatore con un gettone prima della prima rivelazione; When osserva una carta centrale; Then la carta è privata e viene ricoperta.
29. **Indizio oltre il timing** — Given una rivelazione pubblica già avvenuta nel turno; When si tenta di usare un gettone; Then l'uso è rifiutato.
30. **Gettone massimo** — Given tre gettoni e due fallimenti; When il secondo fallimento termina; Then il contatore si azzera e i gettoni restano tre.
31. **Reset personale** — Given un fallimento seguito da una conquista; When la conquista termina; Then il contatore personale è zero.
32. **Royal Reset** — Given due giri completi senza conquista; When termina il turno soglia; Then il mazzo viene rimescolato e ridistribuito.
33. **Nessun reset dopo conquista** — Given una conquista prima della soglia; When termina il turno; Then il contatore globale è zero e non si resetta il mazzo.
34. **Trofei durante reset** — Given trofei già conquistati; When avviene Royal Reset; Then i trofei restano invariati.
35. **Indizi durante reset** — Given gettoni posseduti; When avviene Royal Reset; Then i gettoni restano invariati.
36. **Ordini durante reset** — Given tre ordini pubblici; When avviene Royal Reset; Then gli ordini restano invariati.
37. **Vittoria immediata** — Given un giocatore completa un ordine; When il trofeo viene assegnato; Then la partita termina prima del turno successivo.
38. **Completamento multiplo** — Given un trofeo completa due ordini; When si verifica la vittoria; Then si registrano entrambi e si assegna una sola vittoria.
