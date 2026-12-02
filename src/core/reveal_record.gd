class_name LootRevealRecord
extends RefCounted

var card_id: StringName
var source: StringName
var owner_id: StringName
var position_index: int
var value: int

func _init(configured_card_id: StringName, configured_source: StringName, configured_owner: StringName, configured_position: int, configured_value: int) -> void:
	card_id = configured_card_id
	source = configured_source
	owner_id = configured_owner
	position_index = configured_position
	value = configured_value
