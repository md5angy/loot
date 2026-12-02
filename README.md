# LOOT!

LOOT! è un gioco di carte fantasy 2D per Windows e Steam, centrato su memoria, deduzione, strategia e rischio. Questa repository contiene la specifica di game design della milestone 00.1.1; il gameplay non è ancora implementato.

## Obiettivi

- Partite brevi e accessibili contro bot, con multiplayer online previsto in seguito.
- Vittoria tramite tre ordini pubblici The Royal Orders e trofei T/S/P.
- Presentazione da taverna medievale: tavolo verde rotondo, legno massiccio, goblin e carte leggibili.
- Supporto iniziale italiano/inglese e modello buy-to-play senza pubblicità.

## Stack e requisiti

- Godot 4.3 Stable, GDScript tipizzato e Compatibility Renderer.
- Windows, Git/GitHub e Godot headless per le verifiche.
- GodotSteam, GUT e altre dipendenze sono candidate future e non sono installate.
- Gli script accettano un percorso Godot configurabile e non richiedono modifiche al PATH.

## Avvio

```powershell
.\tools\development\check-godot.ps1 -GodotPath 'C:\percorso\Godot_v4.3-stable_win64_console.exe'
.\tools\development\run-project.ps1 -GodotPath 'C:\percorso\Godot_v4.3-stable_win64.exe'
.\tools\development\validate-project.ps1 -GodotPath 'C:\percorso\Godot_v4.3-stable_win64_console.exe'
```

In alternativa aprire `project.godot` nell'editor Godot 4.3 e avviare la scena principale. La finestra usa una viewport logica 1920×1080, override iniziale 1280×720 e scaling `canvas_items`, adatto a UI 2D ridimensionabile.

## Struttura

`src/` conterrà i layer di codice; `scenes/` le scene; `assets/` gli asset; `content/` i dati; `tests/` le verifiche; `tools/` gli strumenti; `docs/` design, architettura, arte, roadmap, decisioni e audit.

## Stato e roadmap

Stato corrente: fondazione tecnica, baseline Royal Orders e motore iniziale di combinazioni/rischio. Non sono presenti gettoni runtime, Royal Orders runtime, bot, networking o grafica definitiva.

La roadmap completa è in [docs/milestones/roadmap.md](docs/milestones/roadmap.md). La milestone 00.1.1 è chiusa documentalmente; le milestone successive restano pianificate e non iniziate.

Il regolamento canonico approvato è [docs/design/loot-rulebook-v01.md](docs/design/loot-rulebook-v01.md); la validazione del catalogo è in [tools/analysis/validate-royal-orders.ps1](tools/analysis/validate-royal-orders.ps1).

I contratti tecnici sono in [docs/architecture/core-contracts-v01.md](docs/architecture/core-contracts-v01.md). Per eseguire i test del modello Card/Deck: `.\tools\development\run-core-tests.ps1`.

Il playground interattivo è avviabile con: `& 'C:\Users\MILLER\Documents\Godot_v4.3\Godot_v4.3-stable_win64.exe' --path . --editor --scene res://scenes/debug/game_table_playground.tscn`.

Il Combination Lab è raggiungibile dal Development Hub e consente di eseguire fixture deterministiche con il Core Engine reale.

Avviando il progetto normalmente con F5 si apre il Development Hub, da cui sono raggiungibili Deck Playground e Game Table Playground. Entrambi dispongono di `Back to Menu` e di ritorno tramite ESC.
