class_name LootGameEvent
extends RefCounted

var event_type: StringName
var player_id: StringName
var combination_type: StringName
var trophy_type: StringName
var revealed_value: int = -1
var revealed_count: int = 0
var message: String

func _init(configured_type: StringName, configured_player: StringName = &"", configured_message: String = "") -> void:
	event_type = configured_type
	player_id = configured_player
	message = configured_message
