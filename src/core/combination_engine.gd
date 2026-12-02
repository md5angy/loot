class_name LootCombinationEngine
extends RefCounted

const AWAITING_FIRST_REVEAL: StringName = &"awaiting_first_reveal"
const AWAITING_SECOND_REVEAL: StringName = &"awaiting_second_reveal"
const AWAITING_TRIS_COMPLETION: StringName = &"awaiting_tris_completion"
const AWAITING_SEQUENCE_COMPLETION: StringName = &"awaiting_sequence_completion"
const AWAITING_TRIS_POKER_DECISION: StringName = &"awaiting_tris_poker_decision"
const AWAITING_POKER_COMPLETION: StringName = &"awaiting_poker_completion"
const TURN_RESOLUTION: StringName = &"turn_resolution"

static func handle_reveal(state: LootGameState, requester_id: StringName, token: StringName) -> bool:
	if requester_id != state.get_active_player_id() or state.turn_state.resolved:
		return false
	if state.turn_state.attempt_status == TURN_RESOLUTION or state.turn_state.reveal_buffer.size() >= 4:
		return false
	if state.turn_state.attempt_status == AWAITING_TRIS_POKER_DECISION:
		return false
	var reference := _find_reference(state, token)
	if reference == null:
		return false
	var card := state.get_card_for_reference(reference)
	if card == null:
		return false
	var was_poker_completion := state.turn_state.attempt_status == AWAITING_POKER_COMPLETION
	state.turn_state.add_reveal(LootRevealRecord.new(card.id, reference.source, reference.owner_id, reference.position_index, card.value))
	if was_poker_completion:
		state.turn_state.attempt_status = AWAITING_POKER_COMPLETION
	var event := LootGameEvent.new(&"card_revealed", requester_id, "Card revealed")
	event.revealed_value = card.value
	event.revealed_count = state.turn_state.reveal_buffer.size()
	state.last_events.append(event)
	_match_phase_after_reveal(state)
	return true

static func claim_tris(state: LootGameState, requester_id: StringName) -> bool:
	if requester_id != state.get_active_player_id() or state.turn_state.attempt_status != AWAITING_TRIS_POKER_DECISION:
		return false
	if state.turn_state.reveal_buffer.size() != 3:
		return false
	var values := _reveal_values(state)
	if not _all_equal(values):
		return false
	_commit_conquest(state, &"T", state.turn_state.reveal_buffer, "Tris claimed")
	return true

static func risk_poker(state: LootGameState, requester_id: StringName) -> bool:
	if requester_id != state.get_active_player_id() or state.turn_state.attempt_status != AWAITING_TRIS_POKER_DECISION:
		return false
	state.turn_state.risk_started = true
	state.turn_state.attempt_status = AWAITING_POKER_COMPLETION
	state.last_events.append(LootGameEvent.new(&"poker_attempt_started", requester_id, "Poker risk started"))
	if LootCardAccessibility.get_available_references(state).is_empty():
		_fail_turn(state, "No legal fourth card")
	return true

static func _match_phase_after_reveal(state: LootGameState) -> void:
	var count := state.turn_state.reveal_buffer.size()
	var values := _reveal_values(state)
	if count == 1:
		state.turn_state.attempt_status = AWAITING_SECOND_REVEAL
		return
	if count == 2:
		if values[0] == values[1]:
			state.turn_state.recognized_combination = &"tris"
			state.turn_state.attempt_status = AWAITING_TRIS_COMPLETION
			state.last_events.append(_combination_event(state, &"tris", "Tris path recognized"))
		elif _pair_can_be_sequence(values[0], values[1]):
			state.turn_state.recognized_combination = &"sequence"
			state.turn_state.attempt_status = AWAITING_SEQUENCE_COMPLETION
			state.last_events.append(_combination_event(state, &"sequence", "Sequence path recognized"))
		else:
			_fail_turn(state, "Incompatible second card")
		return
	if count == 3:
		if state.turn_state.recognized_combination == &"tris" and _all_equal(values):
			state.turn_state.attempt_status = AWAITING_TRIS_POKER_DECISION
			state.last_events.append(LootGameEvent.new(&"tris_ready_for_decision", state.get_active_player_id(), "Tris ready: claim or risk poker"))
		elif state.turn_state.recognized_combination == &"sequence" and _is_sequence(values):
			_commit_conquest(state, &"S", state.turn_state.reveal_buffer, "Sequence conquered")
		else:
			_fail_turn(state, "Combination failed")
		return
	if count == 4 and state.turn_state.attempt_status == AWAITING_POKER_COMPLETION:
		if _all_equal(values):
			_commit_conquest(state, &"P", state.turn_state.reveal_buffer, "Poker conquered")
		else:
			_fail_turn(state, "Poker failed")

static func _commit_conquest(state: LootGameState, trophy: StringName, records: Array[LootRevealRecord], message: String) -> void:
	var cards: Array[LootCard] = []
	for record in records:
		var card := state.find_card_by_id(record.card_id)
		if card == null:
			_fail_turn(state, "Conquest integrity failure")
			return
		cards.append(card)
	var owner := state.get_active_player()
	if owner == null:
		return
	state.remove_cards_atomically(cards)
	owner.trophy_counts[trophy] = int(owner.trophy_counts.get(trophy, 0)) + 1
	owner.conquered_card_count += cards.size()
	var event := LootGameEvent.new(&"combination_conquered", owner.player_id, message)
	event.combination_type = trophy
	event.trophy_type = trophy
	event.revealed_count = cards.size()
	state.last_events.append(event)
	state.last_events.append(LootGameEvent.new(&"trophy_awarded", owner.player_id, "Trophy %s awarded" % trophy))
	_finish_turn(state, true)

static func _fail_turn(state: LootGameState, message: String) -> void:
	var player_id := state.get_active_player_id()
	state.last_events.append(LootGameEvent.new(&"attempt_failed", player_id, message))
	state.restore_revealed_cards()
	state.last_events.append(LootGameEvent.new(&"cards_restored", player_id, "Revealed cards restored"))
	_finish_turn(state, false)

static func _finish_turn(state: LootGameState, conquered: bool) -> void:
	var player_id := state.get_active_player_id()
	state.turn_state.attempt_status = TURN_RESOLUTION
	state.turn_state.resolved = true
	state.last_events.append(LootGameEvent.new(&"turn_concluded", player_id, "Turn concluded"))
	state.turn_number += 1
	if not conquered:
		state.global_no_conquest_turns += 1
	if not state.players.is_empty():
		state.active_player_index = (state.active_player_index + 1) % state.players.size()
	state.turn_state = LootTurnState.new(state.get_active_player_id())
	state.last_events.append(LootGameEvent.new(&"next_player", state.get_active_player_id(), "Next player"))

static func _find_reference(state: LootGameState, token: StringName) -> LootCardReference:
	for reference in LootCardAccessibility.get_available_references(state):
		if reference.token == token:
			return reference
	return null

static func _reveal_values(state: LootGameState) -> Array[int]:
	var values: Array[int] = []
	for record in state.turn_state.reveal_buffer:
		values.append(record.value)
	return values

static func _all_equal(values: Array[int]) -> bool:
	if values.is_empty():
		return false
	for value in values:
		if value != values[0]:
			return false
	return true

static func _pair_can_be_sequence(first: int, second: int) -> bool:
	return first != second and abs(first - second) <= 2

static func _is_sequence(values: Array[int]) -> bool:
	if values.size() != 3 or values[0] == values[1] or values[0] == values[2] or values[1] == values[2]:
		return false
	values.sort()
	return values[1] == values[0] + 1 and values[2] == values[1] + 1

static func _combination_event(state: LootGameState, combination: StringName, message: String) -> LootGameEvent:
	var event := LootGameEvent.new(&"combination_recognized", state.get_active_player_id(), message)
	event.combination_type = combination
	return event
