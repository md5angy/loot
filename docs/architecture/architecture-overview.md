# Architecture Overview

L'architettura prevista separa Core Game Engine, Application Layer, Presentation Layer, Bot Engine, Simulation Lab, Network Adapter, Steam Adapter e Persistence.

Il Core Engine dovrà essere deterministico, headless e indipendente da UI, scene, animazioni e servizi Steam. Lo stato autorevole sarà separato dalle informazioni visibili al singolo giocatore, così da supportare bot, multiplayer e test senza leaking informativo.

I contratti iniziali sono in [core-contracts-v01.md](core-contracts-v01.md). Il primo codice di dominio è in `src/core/card.gd` e `src/core/deck.gd`: non dipende da grafica, scene, input o Steam ed è eseguibile headless. Royal Orders resta contenuto in dati versionati e seedable nel layer applicativo; il Core deve ricevere solo eventi e stato autorizzato.
