# ADR-0001 — Technology Stack

## Decisione

Usare Godot 4.3 Stable, GDScript tipizzato e Compatibility Renderer.

## Motivazioni

È uno stack adeguato a un gioco 2D Windows-first, leggero, leggibile e adatto a scene UI e test headless. GDScript tipizzato riduce ambiguità; il Compatibility Renderer amplia la compatibilità hardware.

## Vantaggi e limiti

Vantaggi: iterazione rapida, tool integrati, export Windows, buon supporto UI 2D. Limiti: multiplayer e Steam richiederanno adapter dedicati; la compatibilità renderer limita alcune funzionalità grafiche avanzate.

## Alternative considerate

Unity e Unreal sono più ampi ma sovradimensionati per la fondazione 2D; framework custom avrebbero meno tooling e più costo iniziale. GodotSteam e GUT restano candidati futuri, non dipendenze attuali.
