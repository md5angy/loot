class_name LootCardAccessibility
extends RefCounted

static func get_available_references(state: LootGameState) -> Array[LootCardReference]:
	var result: Array[LootCardReference] = []
	if state.turn_state.attempt_status == LootCombinationEngine.AWAITING_TRIS_POKER_DECISION or state.turn_state.attempt_status == LootCombinationEngine.TURN_RESOLUTION:
		return result
	for center_index in range(state.center_cards.size()):
		var center_card := state.center_cards[center_index]
		if center_card != null and not state.turn_state.contains_card(center_card.id):
			result.append(LootCardReference.new(
				StringName("center:%d" % center_index),
				LootCardReference.SOURCE_CENTER,
				&"",
				center_index,
				center_card.id
			))
	for player in state.players:
		var available_indices: Array[int] = []
		for hand_index in range(player.hand.size()):
			var hand_card := player.hand[hand_index]
			if hand_card != null and not state.turn_state.contains_card(hand_card.id):
				available_indices.append(hand_index)
		if available_indices.is_empty():
			continue
		var first_index := available_indices[0]
		var last_index := available_indices[available_indices.size() - 1]
		_add_hand_reference(result, player, first_index)
		if last_index != first_index:
			_add_hand_reference(result, player, last_index)
	return result

static func _add_hand_reference(result: Array[LootCardReference], player: LootPlayerState, hand_index: int) -> void:
	var card := player.hand[hand_index]
	result.append(LootCardReference.new(
		StringName("hand:%s:%d" % [String(player.player_id), hand_index]),
		LootCardReference.SOURCE_HAND,
		player.player_id,
		hand_index,
		card.id
	))
