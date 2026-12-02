extends Control

const GameConfig = preload("res://src/core/game_config.gd")
const GameState = preload("res://src/core/game_state.gd")
const DEVELOPMENT_HUB_SCENE: String = "res://scenes/bootstrap/project_foundation.tscn"

var _state: LootGameState
var _scenario_picker: OptionButton
var _state_label: Label
var _event_log: Label
var _expected_label: Label
var _actions: Array = []
var _action_index: int = 0
var _scenario_index: int = 0
var _scenario_definitions: Array[Dictionary] = []

func _ready() -> void:
	_build_scenarios()
	_build_ui()
	_load_scenario(0)

func _build_scenarios() -> void:
	_scenario_definitions = [
		{"name": "01 • Tris valido", "center": [7, 7, 7], "actions": [&"center:0", &"center:1", &"center:2", &"claim_tris"], "expected": "T assegnato; tre carte conquistate"},
		{"name": "02 • Tris fallito", "center": [7, 7, 8], "actions": [&"center:0", &"center:1", &"center:2"], "expected": "Nessun trofeo; carte ripristinate"},
		{"name": "03 • Sequenza valida", "center": [4, 5, 6], "actions": [&"center:0", &"center:1", &"center:2"], "expected": "S assegnato"},
		{"name": "04 • Sequenza non ordinata", "center": [6, 4, 5], "actions": [&"center:0", &"center:1", &"center:2"], "expected": "S assegnato indipendentemente dall'ordine"},
		{"name": "05 • Sequenza fallita", "center": [4, 5, 5], "actions": [&"center:0", &"center:1", &"center:2"], "expected": "Nessun trofeo; carte ripristinate"},
		{"name": "06 • Seconda incompatibile", "center": [2, 8], "actions": [&"center:0", &"center:1"], "expected": "Fallimento immediato alla seconda carta"},
		{"name": "07 • Poker riuscito", "center": [9, 9, 9, 9], "actions": [&"center:0", &"center:1", &"center:2", &"risk_poker", &"center:3"], "expected": "P assegnato; T non assegnato"},
		{"name": "08 • Poker fallito", "center": [9, 9, 9, 2], "actions": [&"center:0", &"center:1", &"center:2", &"risk_poker", &"center:3"], "expected": "Nessun trofeo; quattro carte ripristinate"},
		{"name": "09 • Conquista da più mani", "hands": [[4], [5], [], []], "center": [6], "actions": [&"hand:player-1:0", &"hand:player-2:0", &"center:0"], "expected": "S da tre sorgenti di mano/centro"},
		{"name": "10 • Mano e centro", "hands": [[4], [], [], []], "center": [5, 6], "actions": [&"hand:player-1:0", &"center:0", &"center:1"], "expected": "S con sorgenti miste"},
		{"name": "11 • Estremi progressivi", "hands": [[4, 6], [], [], []], "center": [5], "actions": [&"hand:player-1:0", &"hand:player-1:1", &"center:0"], "expected": "Estremi aggiornati durante il tentativo"},
		{"name": "12 • Ricompattazione", "hands": [[4, 5], [], [], []], "center": [6], "actions": [&"hand:player-1:0", &"hand:player-1:1", &"center:0"], "expected": "Mano ricompattata dopo conquista"},
		{"name": "13 • Ripristino", "center": [4, 5, 8], "actions": [&"center:0", &"center:1", &"center:2"], "expected": "Posizioni ripristinate dopo fallimento"}
	]

func _build_ui() -> void:
	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 40)
	margin.add_theme_constant_override("margin_top", 30)
	margin.add_theme_constant_override("margin_right", 40)
	margin.add_theme_constant_override("margin_bottom", 30)
	add_child(margin)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 12)
	margin.add_child(content)
	var title := Label.new()
	title.text = "LOOT! — Combination Lab"
	title.add_theme_color_override("font_color", Color("#e9b333"))
	title.add_theme_font_size_override("font_size", 34)
	content.add_child(title)
	var subtitle := Label.new()
	subtitle.text = "DEBUG • real Core Engine scenarios • no second rules implementation"
	subtitle.add_theme_color_override("font_color", Color("#e8dfc2"))
	content.add_child(subtitle)
	var controls := HBoxContainer.new()
	controls.add_theme_constant_override("separation", 8)
	content.add_child(controls)
	var back := _button("Back to Menu")
	back.pressed.connect(_return_to_hub)
	controls.add_child(back)
	_scenario_picker = OptionButton.new()
	_scenario_picker.custom_minimum_size = Vector2(320, 40)
	_scenario_picker.item_selected.connect(_load_scenario)
	controls.add_child(_scenario_picker)
	var reset := _button("Reset Scenario")
	reset.pressed.connect(_reset_scenario)
	controls.add_child(reset)
	var next := _button("Execute Next Action")
	next.pressed.connect(_execute_next_action)
	controls.add_child(next)
	_state_label = Label.new()
	_state_label.add_theme_color_override("font_color", Color("#f1e2bd"))
	_state_label.add_theme_font_size_override("font_size", 20)
	content.add_child(_state_label)
	_expected_label = Label.new()
	_expected_label.add_theme_color_override("font_color", Color("#d7ad4f"))
	content.add_child(_expected_label)
	var event_title := Label.new()
	event_title.text = "Events / action log"
	event_title.add_theme_color_override("font_color", Color("#e9b333"))
	content.add_child(event_title)
	_event_log = Label.new()
	_event_log.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_event_log.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_event_log.add_theme_color_override("font_color", Color("#e8dfc2"))
	content.add_child(_event_log)

func _load_scenario(index: int) -> void:
	_scenario_index = index
	_scenario_picker.clear()
	for definition in _scenario_definitions:
		_scenario_picker.add_item(definition[&"name"])
	_scenario_picker.select(_scenario_index)
	_reset_scenario()

func _reset_scenario() -> void:
	var definition: Dictionary = _scenario_definitions[_scenario_index]
	_state = GameState.new()
	_state.start_new(GameConfig.new(4, 3030 + _scenario_index, 2), &"combination-lab")
	var hands: Array = definition.get(&"hands", [[], [], [], []])
	_state.configure_debug_layout(hands, definition[&"center"])
	_actions = definition[&"actions"].duplicate()
	_action_index = 0
	_event_log.text = "Scenario reset. Initial state loaded."
	_render()

func _execute_next_action() -> void:
	if _state == null or _action_index >= _actions.size():
		return
	var action: StringName = _actions[_action_index]
	var active := _state.get_active_player_id()
	var accepted := false
	if action == &"claim_tris":
		accepted = _state.claim_tris(active)
	elif action == &"risk_poker":
		accepted = _state.risk_poker(active)
	else:
		accepted = _state.reveal_selection(active, action)
	_event_log.text += "\nAction %d %s => %s" % [_action_index + 1, action, "accepted" if accepted else "rejected"]
	for event in _state.last_events:
		_event_log.text += "\n  %s — %s" % [event.event_type, event.message]
	_action_index += 1
	_render()

func _render() -> void:
	var definition: Dictionary = _scenario_definitions[_scenario_index]
	var active := _state.get_active_player_id()
	var player := _state.get_player(&"player-1")
	var trophies: Dictionary = player.trophy_counts
	_state_label.text = "Phase: %s    Active: %s    Action: %d/%d    T:%d S:%d P:%d    Cards: %d    Integrity: %s" % [
		_state.turn_state.attempt_status,
		active,
		_action_index,
		_actions.size(),
		int(trophies.get(&"T", 0)),
		int(trophies.get(&"S", 0)),
		int(trophies.get(&"P", 0)),
		player.conquered_card_count,
		"PASS" if _state.validate_integrity() else "FAIL"
	]
	_expected_label.text = "Expected: %s" % definition[&"expected"]

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		_return_to_hub()
		get_viewport().set_input_as_handled()

func _return_to_hub() -> void:
	get_tree().change_scene_to_file(DEVELOPMENT_HUB_SCENE)

func _button(text: String) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(160, 40)
	return button
