class_name LootPlayerObservation
extends RefCounted

var viewer_id: StringName
var active_player_id: StringName
var turn_number: int
var turn_phase: StringName
var players: Array[Dictionary] = []
var center_positions: Array[Dictionary] = []
var selectable_cards: Array[Dictionary] = []
var public_reveals: Array[Dictionary] = []

static func from_state(state: LootGameState, requested_viewer: StringName) -> LootPlayerObservation:
	var observation := LootPlayerObservation.new()
	observation.viewer_id = requested_viewer
	observation.active_player_id = state.get_active_player_id()
	observation.turn_number = state.turn_number
	observation.turn_phase = state.turn_state.attempt_status
	for player in state.players:
		var player_view: Dictionary = {
			&"player_id": player.player_id,
			&"seat_index": player.seat_index,
			&"display_name": player.display_name,
			&"hand_size": player.hand.size(),
			&"is_active": player.player_id == observation.active_player_id,
			&"trophies": player.trophy_counts.duplicate(true),
			&"conquered_card_count": player.conquered_card_count,
			&"hand_values": []
		}
		if player.player_id == requested_viewer:
			var own_values: Array[int] = []
			for card in player.hand:
				own_values.append(card.value)
			player_view[&"hand_values"] = own_values
		observation.players.append(player_view)
	for center_index in range(state.center_cards.size()):
		var card := state.center_cards[center_index]
		observation.center_positions.append({
			&"index": center_index,
			&"occupied": card != null,
			&"selectable": false
		})
	for record in state.turn_state.reveal_buffer:
		observation.public_reveals.append({
			&"source": record.source,
			&"owner_id": record.owner_id,
			&"position_index": record.position_index,
			&"value": record.value
		})
	if requested_viewer == observation.active_player_id:
		for reference in LootCardAccessibility.get_available_references(state):
			var card_value: Variant = null
			if reference.source == LootCardReference.SOURCE_HAND and reference.owner_id == requested_viewer:
				card_value = state.get_card_for_reference(reference).value
			observation.selectable_cards.append({
				&"token": reference.token,
				&"source": reference.source,
				&"owner_id": reference.owner_id,
				&"position_index": reference.position_index,
				&"value": card_value,
				&"has_value": card_value != null
			})
	return observation
