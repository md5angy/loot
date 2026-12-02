class_name LootTurnState
extends RefCounted

var active_player_id: StringName
var reveal_buffer: Array[LootRevealRecord] = []
var attempt_status: StringName = &"idle"
var recognized_combination: StringName = &""
var risk_started: bool = false
var resolved: bool = false

func _init(configured_player_id: StringName = &"") -> void:
	active_player_id = configured_player_id

func contains_card(card_id: StringName) -> bool:
	for record in reveal_buffer:
		if record.card_id == card_id:
			return true
	return false

func add_reveal(record: LootRevealRecord) -> void:
	reveal_buffer.append(record)
	attempt_status = &"revealing"

func clear_reveals() -> void:
	reveal_buffer.clear()
	attempt_status = &"restored"
	recognized_combination = &""
	risk_started = false
	resolved = false
