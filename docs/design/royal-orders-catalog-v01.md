# LOOT! — The Royal Orders Catalog v0.1

Stato: catalogo sperimentale, **non bilanciato e non definitivamente approvato**.

| Famiglia | ID | Nome | Firma | Richiesta |
|---|---|---|---|---|
| Merchant | M01 | The Merchant's Tribute | TTT | 3T |
| Merchant | M02 | The Royal Treasury | TTS | 2T+S |
| Merchant | M03 | The Guild's Request | TTSS | 2T+2S |
| Merchant | M04 | The Collector | TTTS | 3T+S |
| Merchant | M05 | The Golden Tax | TTP | 2T+P |
| Explorer | E01 | The Ancient Scrolls | SSSS | 4S |
| Explorer | E02 | The Alchemist's Recipe | SST | 2S+T |
| Explorer | E03 | The Lost Expedition | SSST | 3S+T |
| Explorer | E04 | The Secret Passage | SSP | 2S+P |
| Explorer | E05 | The Forgotten Library | SSSP | 3S+P |
| Noble | N01 | The King's Demand | PT | P+T |
| Noble | N02 | The Queen's Jewels | PS | P+S |
| Noble | N03 | The Twin Crowns | PP | 2P |
| Noble | N04 | The Royal Banquet | PTS | P+T+S |
| Noble | N05 | The Goblin's Glory | PPS | 2P+S |

## Uso

Una partita pubblica un ordine per famiglia. La configurazione è la terna `(Merchant, Explorer, Noble)`. Le firme sono insiemi, non sequenze temporali. Il catalogo non garantisce che una terna sia divertente o raggiungibile in ogni stato: questo è oggetto dell'analisi di bilanciamento e degli esperimenti futuri.

## Versioning

La modifica di una firma, di un nome o di una famiglia richiede una nuova versione del catalogo e una nuova analisi delle 125 combinazioni teoriche. Le proposte storiche del sistema a punti restano nei documenti della milestone 00.1, marcate come superate.
