# Architecture Overview

L'architettura prevista separa Core Game Engine, Application Layer, Presentation Layer, Bot Engine, Simulation Lab, Network Adapter, Steam Adapter e Persistence.

Il Core Engine dovrà essere deterministico, headless e indipendente da UI, scene, animazioni e servizi Steam. Lo stato autorevole sarà separato dalle informazioni visibili al singolo giocatore, così da supportare bot, multiplayer e test senza leaking informativo.

In questa milestone i componenti sono solo confini progettuali documentati; non sono implementati.
