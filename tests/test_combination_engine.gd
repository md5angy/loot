extends SceneTree

var _failures: Array[String] = []

func _init() -> void:
	_test_tris_recognition_and_claim()
	_test_tris_risk_and_poker_success()
	_test_poker_failure()
	_test_sequence_permutations()
	_test_sequence_boundaries_and_circular_rejection()
	_test_duplicate_and_incompatible_failures()
	_test_mixed_sources_and_atomic_conquest()
	_test_illegal_actions_and_single_resolution()
	_test_no_fourth_card()
	if _failures.is_empty():
		print("Combination tests: PASS (9 groups)")
		quit(0)
	else:
		for failure in _failures:
			push_error(failure)
		quit(1)

func _test_tris_recognition_and_claim() -> void:
	var state := _fixture([7, 7, 7])
	var active := state.get_active_player_id()
	_assert_true(_reveal_center(state, 0), "tris first")
	_assert_true(_reveal_center(state, 1), "tris second")
	_assert_equal(state.turn_state.attempt_status, LootCombinationEngine.AWAITING_TRIS_COMPLETION, "tris path")
	_assert_true(_reveal_center(state, 2), "tris third")
	_assert_equal(state.turn_state.attempt_status, LootCombinationEngine.AWAITING_TRIS_POKER_DECISION, "tris decision")
	_assert_true(state.claim_tris(active), "claim tris")
	_assert_equal(state.players[0].get_trophy_count(&"T"), 1, "tris trophy")
	_assert_equal(state.players[0].get_trophy_count(&"P"), 0, "no poker trophy")
	_assert_equal(state.players[0].conquered_card_count, 3, "tris conquered cards")
	_assert_true(state.validate_integrity(), "tris integrity")

func _test_tris_risk_and_poker_success() -> void:
	var state := _fixture([7, 7, 7, 7])
	var active := state.get_active_player_id()
	_reveal_center(state, 0)
	_reveal_center(state, 1)
	_reveal_center(state, 2)
	_assert_true(state.risk_poker(active), "risk poker")
	_assert_equal(state.turn_state.attempt_status, LootCombinationEngine.AWAITING_POKER_COMPLETION, "poker phase")
	_assert_true(_reveal_center(state, 3), "poker fourth")
	_assert_equal(state.players[0].get_trophy_count(&"P"), 1, "poker trophy")
	_assert_equal(state.players[0].get_trophy_count(&"T"), 0, "poker replaces tris")
	_assert_equal(state.players[0].conquered_card_count, 4, "poker conquered cards")
	_assert_true(state.validate_integrity(), "poker integrity")

func _test_poker_failure() -> void:
	var state := _fixture([8, 8, 8, 9])
	var active := state.get_active_player_id()
	_reveal_center(state, 0)
	_reveal_center(state, 1)
	_reveal_center(state, 2)
	state.risk_poker(active)
	_assert_true(_reveal_center(state, 3), "failed poker fourth")
	_assert_equal(state.players[0].get_trophy_count(&"T"), 0, "failed poker no tris")
	_assert_equal(state.players[0].get_trophy_count(&"P"), 0, "failed poker no poker")
	_assert_equal(state.players[0].conquered_card_count, 0, "failed poker no cards")
	_assert_true(state.validate_integrity(), "failed poker integrity")

func _test_sequence_permutations() -> void:
	for values in [[4, 5, 6], [4, 6, 5], [5, 4, 6], [5, 6, 4], [6, 4, 5], [4, 5, 3]]:
		var state := _fixture(values)
		_reveal_center(state, 0)
		_reveal_center(state, 1)
		_assert_equal(state.turn_state.recognized_combination, &"sequence", "sequence recognition %s" % str(values))
		_assert_true(_reveal_center(state, 2), "sequence third %s" % str(values))
		_assert_equal(state.players[0].get_trophy_count(&"S"), 1, "sequence trophy %s" % str(values))

func _test_sequence_boundaries_and_circular_rejection() -> void:
	for values in [[1, 2, 3], [10, 11, 12]]:
		var state := _fixture(values)
		_reveal_center(state, 0)
		_reveal_center(state, 1)
		_reveal_center(state, 2)
		_assert_equal(state.players[0].get_trophy_count(&"S"), 1, "boundary sequence %s" % str(values))
	var circular := _fixture([11, 12, 1])
	_reveal_center(circular, 0)
	_assert_true(_reveal_center(circular, 1), "circular second")
	_assert_equal(circular.global_no_conquest_turns, 0, "circular pair remains compatible")
	_assert_true(_reveal_center(circular, 2), "circular third")
	_assert_equal(circular.global_no_conquest_turns, 1, "circular sequence fails")
	_assert_true(circular.players[0].get_trophy_count(&"S") == 0, "circular no sequence")

func _test_duplicate_and_incompatible_failures() -> void:
	var duplicate := _fixture([4, 5, 5])
	_reveal_center(duplicate, 0)
	_reveal_center(duplicate, 1)
	_assert_true(_reveal_center(duplicate, 2), "duplicate sequence third")
	_assert_equal(duplicate.players[0].get_trophy_count(&"S"), 0, "duplicate no sequence")
	var incompatible := _fixture([2, 8])
	_reveal_center(incompatible, 0)
	_assert_true(_reveal_center(incompatible, 1), "incompatible second")
	_assert_equal(incompatible.players[0].get_trophy_count(&"T"), 0, "incompatible no tris")
	_assert_equal(incompatible.global_no_conquest_turns, 1, "incompatible turn failed")

func _test_mixed_sources_and_atomic_conquest() -> void:
	var state := _fixture([5, 6], [4])
	var active := state.get_active_player_id()
	var hand_token := StringName("hand:%s:0" % active)
	_assert_true(state.reveal_selection(active, hand_token), "mixed hand reveal")
	_assert_true(_reveal_center(state, 0), "mixed center reveal one")
	_assert_true(_reveal_center(state, 1), "mixed center reveal two")
	_assert_equal(state.players[0].get_trophy_count(&"S"), 1, "mixed source sequence")
	_assert_equal(state.players[0].hand.size(), 0, "mixed hand compacted")
	_assert_true(state.center_cards[0] == null and state.center_cards[1] == null, "mixed center slots empty")
	_assert_true(state.validate_integrity(), "mixed source integrity")

func _test_illegal_actions_and_single_resolution() -> void:
	var state := _fixture([4, 5, 6])
	var active := state.get_active_player_id()
	var before := _signature(state)
	_assert_true(not state.reveal_selection(&"player-2", &"center:0"), "wrong player rejected")
	_assert_equal(_signature(state), before, "wrong player no mutation")
	_reveal_center(state, 0)
	_reveal_center(state, 1)
	_reveal_center(state, 2)
	var next_player := state.get_active_player_id()
	_assert_true(not state.claim_tris(active), "claim after resolved rejected")
	_assert_equal(state.get_active_player_id(), next_player, "single resolution")
	_assert_true(not state.reveal_selection(next_player, &"center:0"), "old revealed card unavailable")

func _test_no_fourth_card() -> void:
	var state := _fixture([3, 3, 3])
	var active := state.get_active_player_id()
	_reveal_center(state, 0)
	_reveal_center(state, 1)
	_reveal_center(state, 2)
	_assert_true(state.risk_poker(active), "risk with no legal fourth")
	_assert_equal(state.players[0].get_trophy_count(&"P"), 0, "no fourth no poker")
	_assert_true(state.validate_integrity(), "no fourth integrity")

func _fixture(center_values: Array, player_one_hand: Array = []) -> LootGameState:
	var state := LootGameState.new()
	var config := LootGameConfig.new(4, 3003, 2)
	state.start_new(config, &"combination-fixture")
	var hands: Array = [player_one_hand, [], [], []]
	state.configure_debug_layout(hands, center_values)
	return state

func _reveal_center(state: LootGameState, index: int) -> bool:
	return state.reveal_selection(state.get_active_player_id(), StringName("center:%d" % index))

func _signature(state: LootGameState) -> Array[StringName]:
	var result: Array[StringName] = []
	for player in state.players:
		for card in player.hand:
			result.append(card.id)
	for card in state.center_cards:
		if card != null:
			result.append(card.id)
	for card in state.claimed_cards:
		result.append(card.id)
	return result

func _assert_true(condition: bool, label: String) -> void:
	if not condition:
		_failures.append("FAIL: %s" % label)

func _assert_equal(actual: Variant, expected: Variant, label: String) -> void:
	if actual != expected:
		_failures.append("FAIL: %s (actual=%s expected=%s)" % [label, actual, expected])
