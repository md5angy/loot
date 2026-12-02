class_name LootCardReference
extends RefCounted

const SOURCE_CENTER: StringName = &"center"
const SOURCE_HAND: StringName = &"hand"

var token: StringName
var source: StringName
var owner_id: StringName
var position_index: int
var card_id: StringName

func _init(configured_token: StringName, configured_source: StringName, configured_owner: StringName, configured_position: int, configured_card_id: StringName) -> void:
	token = configured_token
	source = configured_source
	owner_id = configured_owner
	position_index = configured_position
	card_id = configured_card_id
