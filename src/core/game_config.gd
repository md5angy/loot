class_name LootGameConfig
extends RefCounted

const MIN_PLAYERS: int = 2
const MAX_PLAYERS: int = 6

var player_count: int
var seed_value: int
var royal_reset_rounds: int

func _init(configured_player_count: int = 4, configured_seed: int = 0, configured_reset_rounds: int = 2) -> void:
	player_count = configured_player_count
	seed_value = configured_seed
	royal_reset_rounds = configured_reset_rounds

func validate() -> bool:
	return player_count >= MIN_PLAYERS and player_count <= MAX_PLAYERS and royal_reset_rounds >= 1

func cards_per_player() -> int:
	match player_count:
		2, 3:
			return 10
		4:
			return 8
		5:
			return 6
		6:
			return 5
		_:
			return 0

func center_card_count() -> int:
	match player_count:
		2:
			return 28
		3:
			return 18
		4:
			return 16
		5, 6:
			return 18
		_:
			return 0

func royal_reset_threshold_turns() -> int:
	return player_count * royal_reset_rounds
