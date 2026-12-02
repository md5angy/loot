extends Control

const GameConfig = preload("res://src/core/game_config.gd")
const GameState = preload("res://src/core/game_state.gd")
const DEVELOPMENT_HUB_SCENE: String = "res://scenes/bootstrap/project_foundation.tscn"

var _state: LootGameState
var _viewer_index: int = 0
var _seed_input: LineEdit
var _perspective: OptionButton
var _status_label: Label
var _log_label: Label
var _table_area: Control
var _claim_tris_button: Button
var _risk_poker_button: Button
var _log_lines: Array[String] = []

func _ready() -> void:
	_build_shell()
	_new_game()

func _build_shell() -> void:
	var margin := MarginContainer.new()
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 28)
	margin.add_theme_constant_override("margin_top", 22)
	margin.add_theme_constant_override("margin_right", 28)
	margin.add_theme_constant_override("margin_bottom", 22)
	add_child(margin)

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 10)
	margin.add_child(content)

	var title := Label.new()
	title.text = "LOOT! — Game Table Playground"
	title.add_theme_color_override("font_color", Color("#e9b333"))
	title.add_theme_font_size_override("font_size", 30)
	content.add_child(title)

	var subtitle := Label.new()
	subtitle.text = "DEBUG • state, deterministic dealing, accessibility and reveal buffer"
	subtitle.add_theme_color_override("font_color", Color("#e8dfc2"))
	content.add_child(subtitle)

	var controls := HBoxContainer.new()
	controls.add_theme_constant_override("separation", 8)
	content.add_child(controls)
	var back_button := _button("Back to Menu")
	back_button.pressed.connect(_return_to_hub)
	controls.add_child(back_button)
	_seed_input = LineEdit.new()
	_seed_input.custom_minimum_size = Vector2(130, 38)
	_seed_input.placeholder_text = "seed"
	controls.add_child(_seed_input)
	var new_button := _button("New Game")
	new_button.pressed.connect(_new_game)
	controls.add_child(new_button)
	var reset_button := _button("Reset same seed")
	reset_button.pressed.connect(_new_game)
	controls.add_child(reset_button)
	var next_button := _button("Next Turn DEBUG")
	next_button.pressed.connect(_next_turn)
	controls.add_child(next_button)
	_claim_tris_button = _button("Claim Tris")
	_claim_tris_button.pressed.connect(_claim_tris)
	controls.add_child(_claim_tris_button)
	_risk_poker_button = _button("Risk Poker")
	_risk_poker_button.pressed.connect(_risk_poker)
	controls.add_child(_risk_poker_button)
	var restore_button := _button("Restore Revealed")
	restore_button.pressed.connect(_restore_revealed)
	controls.add_child(restore_button)
	var perspective_label := Label.new()
	perspective_label.text = "  Perspective"
	perspective_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	perspective_label.add_theme_color_override("font_color", Color("#e8dfc2"))
	controls.add_child(perspective_label)
	_perspective = OptionButton.new()
	_perspective.custom_minimum_size = Vector2(150, 38)
	_perspective.item_selected.connect(_change_perspective)
	controls.add_child(_perspective)

	_status_label = Label.new()
	_status_label.add_theme_color_override("font_color", Color("#f1e2bd"))
	_status_label.add_theme_font_size_override("font_size", 17)
	content.add_child(_status_label)

	_table_area = Control.new()
	_table_area.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_table_area.custom_minimum_size = Vector2(0, 650)
	content.add_child(_table_area)

	_log_label = Label.new()
	_log_label.custom_minimum_size = Vector2(0, 44)
	_log_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_log_label.add_theme_color_override("font_color", Color("#d7cba8"))
	content.add_child(_log_label)

func _new_game() -> void:
	var seed_value := _seed_input.text.to_int() if _seed_input != null and not _seed_input.text.is_empty() else 2002
	_seed_input.text = str(seed_value)
	_state = GameState.new()
	_state.start_new(GameConfig.new(4, seed_value, 2), &"debug-game")
	_viewer_index = 0
	_log_lines.clear()
	_log("New Game: seed %d" % seed_value)
	_render()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		_return_to_hub()
		get_viewport().set_input_as_handled()

func _return_to_hub() -> void:
	get_tree().change_scene_to_file(DEVELOPMENT_HUB_SCENE)

func _claim_tris() -> void:
	var viewer_id := StringName("player-%d" % (_viewer_index + 1))
	if _state.claim_tris(viewer_id):
		_log_events()
	else:
		_log("Illegal Claim Tris rejected")
	_render()

func _risk_poker() -> void:
	var viewer_id := StringName("player-%d" % (_viewer_index + 1))
	if _state.risk_poker(viewer_id):
		_log_events()
	else:
		_log("Illegal Risk Poker rejected")
	_render()

func _next_turn() -> void:
	if _state == null:
		return
	_state.advance_turn_debug()
	_log("Next Turn DEBUG: active %s" % _state.get_active_player_id())
	_render()

func _restore_revealed() -> void:
	if _state == null:
		return
	_state.restore_revealed_cards()
	_log("Reveal buffer restored")
	_render()

func _change_perspective(index: int) -> void:
	_viewer_index = index
	_log("Perspective: player-%d" % (_viewer_index + 1))
	_render()

func _on_selection_pressed(token: StringName) -> void:
	var viewer_id := StringName("player-%d" % (_viewer_index + 1))
	if _state.reveal_selection(viewer_id, token):
		_log_events()
	else:
		_log("Illegal selection rejected: %s" % token)
	_render()

func _render() -> void:
	if _state == null:
		return
	var viewer_id := StringName("player-%d" % (_viewer_index + 1))
	var observation := _state.get_observation(viewer_id)
	_perspective.clear()
	for player_index in range(_state.players.size()):
		_perspective.add_item("Player %d" % (player_index + 1))
	_perspective.select(_viewer_index)
	_status_label.text = "Seed: %d    Turn: %d    Phase: %s    Active: %s    Viewer: %s    Reveal buffer: %d    Deck integrity: %s" % [
		_state.config.seed_value,
		observation.turn_number,
		observation.turn_phase,
		observation.active_player_id,
		observation.viewer_id,
		observation.public_reveals.size(),
		"PASS" if _state.validate_integrity() else "FAIL"
	]
	_claim_tris_button.disabled = observation.viewer_id != observation.active_player_id or observation.turn_phase != LootCombinationEngine.AWAITING_TRIS_POKER_DECISION
	_risk_poker_button.disabled = observation.viewer_id != observation.active_player_id or observation.turn_phase != LootCombinationEngine.AWAITING_TRIS_POKER_DECISION
	_log_label.text = "Log: " + " | ".join(_log_lines)
	for child in _table_area.get_children():
		child.queue_free()
	_build_table(observation)

func _build_table(observation: LootPlayerObservation) -> void:
	var table := Panel.new()
	table.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	table.add_theme_stylebox_override("panel", _style(Color("#245044"), Color("#6b472b"), 8, 8))
	_table_area.add_child(table)

	var center_panel := PanelContainer.new()
	_set_anchors(center_panel, 0.29, 0.22, 0.71, 0.78)
	center_panel.add_theme_stylebox_override("panel", _style(Color("#1c4138"), Color("#d7ad4f"), 6, 2))
	table.add_child(center_panel)
	var center_grid := GridContainer.new()
	center_grid.columns = 4
	center_grid.add_theme_constant_override("h_separation", 8)
	center_grid.add_theme_constant_override("v_separation", 8)
	center_panel.add_child(center_grid)
	var selectable := _selection_map(observation)
	var public_values := _public_center_values(observation)
	for center_view in observation.center_positions:
		var center_index: int = center_view[&"index"]
		var token := StringName("center:%d" % center_index)
		var visible_value: Variant = public_values.get(center_index, null)
		if selectable.has(token):
			var button := _card_button("?", Color("#f1e2bd"))
			button.tooltip_text = "Central card %d" % center_index
			button.pressed.connect(_on_selection_pressed.bind(token))
			center_grid.add_child(button)
		elif visible_value != null:
			center_grid.add_child(_card_label(str(visible_value), Color("#f1e2bd")))
		elif center_view[&"occupied"]:
			center_grid.add_child(_card_label("?", Color("#c7b98d")))
		else:
			center_grid.add_child(_card_label("—", Color("#6b7b6e")))

	for player_view in observation.players:
		var seat_index: int = player_view[&"seat_index"]
		var panel := PanelContainer.new()
		var anchors := _player_anchors(seat_index)
		_set_anchors(panel, anchors.x, anchors.y, anchors.z, anchors.w)
		var is_active: bool = player_view[&"is_active"]
		panel.add_theme_stylebox_override("panel", _style(Color("#3d2920") if not is_active else Color("#58411f"), Color("#e9b333") if is_active else Color("#7d6441"), 6, 3 if is_active else 1))
		table.add_child(panel)
		var player_box := VBoxContainer.new()
		player_box.add_theme_constant_override("separation", 4)
		panel.add_child(player_box)
		var name_label := Label.new()
		var trophies: Dictionary = player_view[&"trophies"]
		name_label.text = "%s%s\nT:%d  S:%d  P:%d  Cards:%d" % [
			player_view[&"display_name"],
			"  • ACTIVE" if is_active else "",
			int(trophies.get(&"T", 0)),
			int(trophies.get(&"S", 0)),
			int(trophies.get(&"P", 0)),
			int(player_view.get(&"conquered_card_count", 0))
		]
		name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		name_label.add_theme_color_override("font_color", Color("#f1e2bd"))
		player_box.add_child(name_label)
		var hand_box := HBoxContainer.new()
		hand_box.alignment = BoxContainer.ALIGNMENT_CENTER
		hand_box.add_theme_constant_override("separation", 3)
		player_box.add_child(hand_box)
		var hand_values: Array = player_view[&"hand_values"]
		var hand_size: int = player_view[&"hand_size"]
		for hand_index in range(hand_size):
			var token := StringName("hand:%s:%d" % [String(player_view[&"player_id"]), hand_index])
			var hand_text := "?"
			if hand_index < hand_values.size():
				hand_text = str(hand_values[hand_index])
			else:
				var public_hand_value: Variant = _public_hand_value(observation, player_view[&"player_id"], hand_index)
				if public_hand_value != null:
					hand_text = str(public_hand_value)
			if selectable.has(token):
				var hand_button := _card_button(hand_text, Color("#f1e2bd"))
				hand_button.tooltip_text = "Accessible hand extreme"
				hand_button.pressed.connect(_on_selection_pressed.bind(token))
				hand_box.add_child(hand_button)
			else:
				hand_box.add_child(_card_label(hand_text, Color("#c7b98d")))

func _selection_map(observation: LootPlayerObservation) -> Dictionary:
	var result: Dictionary = {}
	for selection in observation.selectable_cards:
		result[selection[&"token"]] = selection
	return result

func _public_center_values(observation: LootPlayerObservation) -> Dictionary:
	var result: Dictionary = {}
	for reveal in observation.public_reveals:
		if reveal[&"source"] == &"center":
			result[reveal[&"position_index"]] = reveal[&"value"]
	return result

func _public_hand_value(observation: LootPlayerObservation, owner_id: StringName, position_index: int) -> Variant:
	for reveal in observation.public_reveals:
		if reveal[&"source"] == &"hand" and reveal[&"owner_id"] == owner_id and reveal[&"position_index"] == position_index:
			return reveal[&"value"]
	return null

func _player_anchors(seat_index: int) -> Vector4:
	match seat_index:
		0:
			return Vector4(0.31, 0.82, 0.69, 1.0)
		1:
			return Vector4(0.01, 0.34, 0.28, 0.66)
		2:
			return Vector4(0.31, 0.01, 0.69, 0.18)
		_:
			return Vector4(0.72, 0.34, 0.99, 0.66)

func _button(text: String) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(150, 38)
	return button

func _card_button(text: String, color: Color) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(52, 48)
	button.add_theme_color_override("font_color", Color("#19352f"))
	button.add_theme_font_size_override("font_size", 18)
	button.add_theme_stylebox_override("normal", _style(color, Color("#d7ad4f"), 4, 1))
	return button

func _card_label(text: String, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.custom_minimum_size = Vector2(52, 48)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_color_override("font_color", Color("#19352f"))
	label.add_theme_font_size_override("font_size", 18)
	label.add_theme_stylebox_override("normal", _style(color, Color("#a88a50"), 4, 1))
	return label

func _style(background: Color, border: Color, radius: int, border_width: int) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = background
	style.border_color = border
	style.set_border_width_all(border_width)
	style.set_corner_radius_all(radius)
	style.content_margin_left = 6
	style.content_margin_right = 6
	style.content_margin_top = 6
	style.content_margin_bottom = 6
	return style

func _set_anchors(control: Control, left: float, top: float, right: float, bottom: float) -> void:
	control.anchor_left = left
	control.anchor_top = top
	control.anchor_right = right
	control.anchor_bottom = bottom
	control.offset_left = 0
	control.offset_top = 0
	control.offset_right = 0
	control.offset_bottom = 0
	control.grow_horizontal = Control.GROW_DIRECTION_BOTH
	control.grow_vertical = Control.GROW_DIRECTION_BOTH

func _log(message: String) -> void:
	_log_lines.append(message)
	if _log_lines.size() > 4:
		_log_lines.pop_front()

func _log_events() -> void:
	for event in _state.last_events:
		_log("%s: %s" % [event.event_type, event.message])
