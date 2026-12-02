class_name LootPlayerState
extends RefCounted

var player_id: StringName
var seat_index: int
var display_name: String
var hand: Array[LootCard] = []
var trophy_counts: Dictionary = {&"T": 0, &"S": 0, &"P": 0}
var clue_tokens: int = 1
var personal_failures: int = 0
var conquered_card_count: int = 0

func _init(configured_id: StringName, configured_seat: int, configured_name: String) -> void:
	player_id = configured_id
	seat_index = configured_seat
	display_name = configured_name

func sort_hand() -> void:
	hand.sort_custom(_sort_cards)

static func _sort_cards(left: LootCard, right: LootCard) -> bool:
	if left.value == right.value:
		return String(left.id) < String(right.id)
	return left.value < right.value

func hand_size() -> int:
	return hand.size()

func get_trophy_count(trophy: StringName) -> int:
	return int(trophy_counts.get(trophy, 0))
