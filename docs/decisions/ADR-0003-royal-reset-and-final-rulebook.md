# ADR-0003 — Royal Reset and Final Rulebook

- Stato: **approvato per il prototipo**
- Milestone: 00.1.1 final design approval
- Data: 2026-12-02

## Contesto

La frammentazione del mazzo può rendere non accessibili le combinazioni residue. Il Product Owner ha approvato Royal Reset e ha richiesto un regolamento canonico prima della progettazione del Core Game Engine.

## Alternative considerate

Ricircolo controllato della riserva, ricircolo solo allo stallo e riserva tampone erano state analizzate nella 00.1.1. Sono superate come baseline: la scelta approvata è Royal Reset dopo due giri completi senza conquista.

## Decisioni approvate

- Royal Reset si attiva solo a conclusione del turno soglia, senza turno extra.
- La soglia iniziale è due giri completi, parametrica per numero di giocatori.
- Si recuperano tutte le 48 carte, si rimescola deterministicamente e si ridistribuisce.
- Trofei, tre ordini e gettoni restano invariati; le informazioni sulle vecchie posizioni vengono invalidate.
- Il contatore globale si azzera; i contatori personali restano invariati.
- Il poker sostituisce il tris: un solo trofeo per turno.
- Il riconoscimento è automatico; non è richiesta una dichiarazione preventiva.
- Il rulebook v0.1 è la Single Source of Truth funzionale.

## Conseguenze architetturali

Il Core futuro dovrà rappresentare separatamente stato pubblico, stato privato, trofei, ordini, contatori personali, contatore globale e stato PRNG. Royal Reset deve essere un evento deterministico e headless. Il layer Presentation non può decidere vittorie o accessibilità.

## Rischi residui e validazioni future

Royal Reset non dimostra terminazione matematica e può aumentare la durata. Simulation Lab dovrà misurare reset, durata, vantaggio del primo giocatore, frequenza degli ordini e casi non terminati. La verifica IP resta prerequisito commerciale e non è una certificazione legale.
