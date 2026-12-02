# ADR-0002 — The Royal Orders

- Stato: **proposta per approvazione umana**
- Milestone: 00.1.1
- Data: 2026-12-02

## Contesto

La milestone 00.1 usava un obiettivo a punti con target 10, round finale e spareggi. Il product owner ha richiesto il mantenimento delle combinazioni e del rischio, sostituendo la vittoria a punti con ordini reali basati sui trofei conquistati.

## Decisione proposta

Adottare tre ordini pubblici per partita, uno Merchant, uno Explorer e uno Noble. Un tris genera T, una sequenza genera S e un poker genera **solo P**, senza T. I trofei sono permanenti e possono concorrere a più ordini. Il primo giocatore che completa almeno un ordine vince immediatamente.

Il catalogo v0.1 e l'algoritmo seedable sono documentali e sperimentali. La generazione non viene implementata nella 00.1.1.

## Conseguenze

- Rimosse come regole attive vittoria a punti, target 10, round finale e spareggi.
- La frammentazione delle carte influenza direttamente la raggiungibilità degli ordini.
- Il primo giocatore può avere un vantaggio maggiore perché la vittoria è immediata.
- Serve una politica approvata per ricircolo e stallo.
- Serve verifica IP prima della pubblicazione commerciale; questo ADR non è una certificazione legale.

## Alternative scartate per ora

Mantenere il punteggio cumulativo, consumare gli ordini al completamento, o introdurre automaticamente il ricircolo. Sono mantenute come storia/alternative nei documenti di design e non sono decisioni attive.
