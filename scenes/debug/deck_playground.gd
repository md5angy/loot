extends Control

const Deck = preload("res://src/core/deck.gd")
const DEVELOPMENT_HUB_SCENE: String = "res://scenes/bootstrap/project_foundation.tscn"

var _deck: LootDeck

@onready var _seed_input: LineEdit = %SeedInput
@onready var _status_label: Label = %StatusLabel
@onready var _card_grid: GridContainer = %CardGrid

func _ready() -> void:
	_deck = Deck.new(1001)
	_seed_input.text = "1001"
	%BackButton.pressed.connect(_return_to_hub)
	%ShuffleButton.pressed.connect(_on_shuffle_pressed)
	%ResetButton.pressed.connect(_on_reset_pressed)
	_render()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		_return_to_hub()
		get_viewport().set_input_as_handled()

func _return_to_hub() -> void:
	get_tree().change_scene_to_file(DEVELOPMENT_HUB_SCENE)

func _on_shuffle_pressed() -> void:
	var seed_value := _read_seed()
	_deck.shuffle(seed_value)
	_render()

func _on_reset_pressed() -> void:
	var seed_value := _read_seed()
	_deck.reset(seed_value)
	_render()

func _read_seed() -> int:
	return _seed_input.text.to_int()

func _render() -> void:
	for child in _card_grid.get_children():
		child.queue_free()
	for card in _deck.get_cards_snapshot():
		var card_label := Label.new()
		card_label.custom_minimum_size = Vector2(130.0, 62.0)
		card_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		card_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		card_label.add_theme_color_override("font_color", Color("#19352f"))
		card_label.add_theme_color_override("font_shadow_color", Color("#d7ad4f"))
		card_label.add_theme_constant_override("shadow_offset_x", 1)
		card_label.add_theme_constant_override("shadow_offset_y", 1)
		card_label.add_theme_font_size_override("font_size", 22)
		card_label.text = "%02d\n%s" % [card.value, card.id]
		card_label.tooltip_text = "Valore %d — %s" % [card.value, card.id]
		var card_style := StyleBoxFlat.new()
		card_style.bg_color = Color("#f1e2bd")
		card_style.border_color = Color("#d7ad4f")
		card_style.set_border_width_all(2)
		card_style.corner_radius_top_left = 6
		card_style.corner_radius_top_right = 6
		card_style.corner_radius_bottom_left = 6
		card_style.corner_radius_bottom_right = 6
		card_label.add_theme_stylebox_override("normal", card_style)
		_card_grid.add_child(card_label)
	_status_label.text = "Seed: %d    Carte: %d    Integrità: %s" % [
		_deck.seed_value(),
		_deck.total_count(),
		"PASS" if _deck.validate_integrity() else "FAIL"
	]
