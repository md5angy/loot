class_name LootCard
extends RefCounted

## Immutable domain value: identity is separate from the gameplay value.
var _id: StringName
var _value: int
var _copy_index: int

var id: StringName:
	get:
		return _id

var value: int:
	get:
		return _value

var copy_index: int:
	get:
		return _copy_index

func _init(card_id: StringName, card_value: int, card_copy_index: int) -> void:
	_id = card_id
	_value = card_value
	_copy_index = card_copy_index

func to_text() -> String:
	return "%s:%d" % [String(id), value]
