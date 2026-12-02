# Istruzioni per gli agenti

- Usare GDScript tipizzato e mantenere compatibilità con Godot 4.3.
- Separare Core Engine, Application Layer e Presentation Layer.
- Il Core Engine non deve dipendere da grafica, scene o Steam; deve restare deterministico e utilizzabile headless.
- Non introdurre dipendenze senza approvazione, né modificare regole approvate senza autorizzazione.
- I bot futuri non devono usare informazioni nascoste non accessibili ai giocatori.
- Ogni milestone deve includere verifiche riproducibili e un report.
- Non eseguire commit o push senza autorizzazione.
- Riportare sempre un messaggio di commit suggerito, pronto da copiare in GitHub Desktop.
- Preservare modifiche locali preesistenti e non usare reset/clean distruttivi.
