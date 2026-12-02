extends SceneTree

var _failures: Array[String] = []

func _init() -> void:
	_test_config()
	_test_initial_state()
	_test_distribution_for_all_player_counts()
	_test_deterministic_distribution()
	_test_turn_rotation()
	_test_accessible_extremes()
	_test_progressive_extreme_and_restore()
	_test_center_accessibility()
	_test_edge_hands_and_empty_center()
	_test_illegal_references_do_not_mutate()
	_test_observation_privacy()
	_test_integrity_after_reveals()
	if _failures.is_empty():
		print("Game table tests: PASS (12 groups)")
		quit(0)
	else:
		for failure in _failures:
			push_error(failure)
		quit(1)

func _test_config() -> void:
	for player_count in range(2, 7):
		var config := LootGameConfig.new(player_count, 10, 2)
		_assert_true(config.validate(), "valid config %d" % player_count)
		_assert_equal(config.cards_per_player() * player_count + config.center_card_count(), 48, "setup total %d" % player_count)
	_assert_true(not LootGameConfig.new(1, 10, 2).validate(), "reject one player")
	_assert_true(not LootGameConfig.new(7, 10, 2).validate(), "reject seven players")
	_assert_true(not LootGameConfig.new(4, 10, 0).validate(), "reject zero reset rounds")

func _test_initial_state() -> void:
	var state := _new_state(4, 42)
	_assert_equal(state.players.size(), 4, "player initialization")
	for player in state.players:
		_assert_equal(player.trophy_counts, {&"T": 0, &"S": 0, &"P": 0}, "initial trophies")
		_assert_equal(player.clue_tokens, 1, "initial clue token")
		_assert_equal(player.personal_failures, 0, "initial personal failures")
	_assert_true(state.validate_integrity(), "initial state integrity")

func _test_distribution_for_all_player_counts() -> void:
	for player_count in range(2, 7):
		var state := _new_state(player_count, 100 + player_count)
		for player in state.players:
			_assert_equal(player.hand.size(), state.config.cards_per_player(), "hand size %d" % player_count)
		_assert_equal(state.center_cards.size(), state.config.center_card_count(), "center size %d" % player_count)
		_assert_true(state.validate_integrity(), "integrity %d" % player_count)

func _test_deterministic_distribution() -> void:
	var first := _new_state(4, 777)
	var second := _new_state(4, 777)
	_assert_equal(_state_signature(first), _state_signature(second), "same seed state")
	_assert_equal(first.active_player_index, second.active_player_index, "same seed first player")

func _test_turn_rotation() -> void:
	var state := _new_state(4, 12)
	var first_id := state.get_active_player_id()
	var seen: Dictionary = {}
	for _turn_index in range(4):
		seen[state.get_active_player_id()] = true
		state.advance_turn_debug()
	_assert_equal(seen.size(), 4, "full turn rotation")
	_assert_equal(state.get_active_player_id(), first_id, "rotation returns to first")
	_assert_equal(state.turn_number, 5, "turn number")

func _test_accessible_extremes() -> void:
	var state := _new_state(4, 21)
	var references := LootCardAccessibility.get_available_references(state)
	for player in state.players:
		var hand_refs := _references_for_owner(references, player.player_id)
		_assert_equal(hand_refs.size(), 2, "two hand extremes")
		for reference in hand_refs:
			_assert_true(reference.position_index == 0 or reference.position_index == player.hand.size() - 1, "only hand extremes")
	var inner := LootCardReference.new(&"hand:invalid:1", LootCardReference.SOURCE_HAND, state.players[0].player_id, 1, &"none")
	_assert_true(not _contains_token(references, inner.token), "inner card unavailable")

func _test_progressive_extreme_and_restore() -> void:
	var state := _new_state(4, 22)
	var active_id := state.get_active_player_id()
	var initial := LootCardAccessibility.get_available_references(state)
	var first_hand := _first_reference_for_owner(initial, active_id)
	_assert_true(first_hand != null, "active hand reference exists")
	_assert_true(state.reveal_selection(active_id, first_hand.token), "reveal first hand extreme")
	var after_first := LootCardAccessibility.get_available_references(state)
	_assert_true(not _contains_card_id(after_first, first_hand.card_id), "revealed card unavailable")
	var next_hand := _first_reference_for_owner(after_first, active_id)
	_assert_true(next_hand != null and next_hand.position_index != first_hand.position_index, "progressive next extreme")
	state.restore_revealed_cards()
	_assert_equal(state.turn_state.reveal_buffer.size(), 0, "restore reveal buffer")
	_assert_true(_contains_token(LootCardAccessibility.get_available_references(state), first_hand.token), "restored extreme")

func _test_center_accessibility() -> void:
	var state := _new_state(4, 23)
	var references := LootCardAccessibility.get_available_references(state)
	var center_reference := _first_center_reference(references)
	_assert_true(center_reference != null, "center card available")
	var active_id := state.get_active_player_id()
	_assert_true(state.reveal_selection(active_id, center_reference.token), "reveal center card")
	_assert_true(not _contains_token(LootCardAccessibility.get_available_references(state), center_reference.token), "revealed center unavailable")

func _test_edge_hands_and_empty_center() -> void:
	var state := _new_state(4, 231)
	var player := state.players[0]
	player.hand.clear()
	player.hand.append(LootCard.new(&"duplicate-a", 7, 1))
	player.hand.append(LootCard.new(&"duplicate-b", 7, 2))
	player.sort_hand()
	var duplicate_refs := _references_for_owner(LootCardAccessibility.get_available_references(state), player.player_id)
	_assert_equal(duplicate_refs.size(), 2, "duplicate values keep distinct extremes")
	_assert_true(duplicate_refs[0].card_id != duplicate_refs[1].card_id, "duplicate values keep distinct ids")
	var first_card := player.hand[0]
	player.hand.clear()
	player.hand.append(first_card)
	var one_card_refs := _references_for_owner(LootCardAccessibility.get_available_references(state), player.player_id)
	_assert_equal(one_card_refs.size(), 1, "one-card hand has one extreme")
	player.hand.clear()
	var empty_hand_refs := _references_for_owner(LootCardAccessibility.get_available_references(state), player.player_id)
	_assert_equal(empty_hand_refs.size(), 0, "empty hand has no extreme")
	state.center_cards[0] = null
	var center_refs := LootCardAccessibility.get_available_references(state)
	_assert_true(not _contains_token(center_refs, &"center:0"), "empty center position unavailable")

func _test_illegal_references_do_not_mutate() -> void:
	var state := _new_state(4, 24)
	var before := _state_signature(state)
	_assert_true(not state.reveal_selection(&"player-999", &"center:0"), "unauthorized action rejected")
	_assert_true(not state.reveal_selection(state.get_active_player_id(), &"center:999"), "missing reference rejected")
	_assert_equal(_state_signature(state), before, "illegal action no mutation")

func _test_observation_privacy() -> void:
	var state := _new_state(4, 25)
	var viewer := state.get_active_player_id()
	var observation := state.get_observation(viewer)
	for player_view in observation.players:
		if player_view[&"player_id"] == viewer:
			_assert_equal(player_view[&"hand_values"].size(), state.config.cards_per_player(), "own hand visible")
		else:
			_assert_equal(player_view[&"hand_values"].size(), 0, "opponent hand hidden")
	for center_view in observation.center_positions:
		_assert_true(not center_view.has(&"value"), "center value hidden")
	var reference := _first_center_reference(LootCardAccessibility.get_available_references(state))
	state.reveal_selection(viewer, reference.token)
	var after_reveal := state.get_observation(viewer)
	_assert_equal(after_reveal.public_reveals.size(), 1, "public reveal visible")
	_assert_true(not after_reveal.public_reveals[0].has(&"card_id"), "internal id hidden")

func _test_integrity_after_reveals() -> void:
	var state := _new_state(4, 26)
	var observation := state.get_observation(state.get_active_player_id())
	for selectable in observation.selectable_cards.slice(0, mini(4, observation.selectable_cards.size())):
		state.reveal_selection(state.get_active_player_id(), selectable[&"token"])
	_assert_true(state.validate_integrity(), "integrity after reveal buffer")
	state.restore_revealed_cards()
	_assert_true(state.validate_integrity(), "integrity after restore")

func _new_state(player_count: int, seed_value: int) -> LootGameState:
	var state := LootGameState.new()
	state.start_new(LootGameConfig.new(player_count, seed_value, 2))
	return state

func _references_for_owner(references: Array[LootCardReference], owner_id: StringName) -> Array[LootCardReference]:
	var result: Array[LootCardReference] = []
	for reference in references:
		if reference.source == LootCardReference.SOURCE_HAND and reference.owner_id == owner_id:
			result.append(reference)
	return result

func _first_reference_for_owner(references: Array[LootCardReference], owner_id: StringName) -> LootCardReference:
	for reference in references:
		if reference.source == LootCardReference.SOURCE_HAND and reference.owner_id == owner_id:
			return reference
	return null

func _first_center_reference(references: Array[LootCardReference]) -> LootCardReference:
	for reference in references:
		if reference.source == LootCardReference.SOURCE_CENTER:
			return reference
	return null

func _contains_token(references: Array[LootCardReference], token: StringName) -> bool:
	for reference in references:
		if reference.token == token:
			return true
	return false

func _contains_card_id(references: Array[LootCardReference], card_id: StringName) -> bool:
	for reference in references:
		if reference.card_id == card_id:
			return true
	return false

func _state_signature(state: LootGameState) -> Array[StringName]:
	var result: Array[StringName] = []
	for player in state.players:
		for card in player.hand:
			result.append(card.id)
	for card in state.center_cards:
		if card != null:
			result.append(card.id)
	return result

func _assert_true(condition: bool, label: String) -> void:
	if not condition:
		_failures.append("FAIL: %s" % label)

func _assert_equal(actual: Variant, expected: Variant, label: String) -> void:
	if actual != expected:
		_failures.append("FAIL: %s (actual=%s expected=%s)" % [label, actual, expected])
