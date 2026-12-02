class_name LootGameState
extends RefCounted

var game_id: StringName
var config: LootGameConfig
var players: Array[LootPlayerState] = []
var center_cards: Array[LootCard] = []
var claimed_cards: Array[LootCard] = []
var active_player_index: int = 0
var turn_number: int = 1
var global_no_conquest_turns: int = 0
var turn_state: LootTurnState = LootTurnState.new()
var last_events: Array[LootGameEvent] = []

func start_new(configured_config: LootGameConfig, configured_game_id: StringName = &"debug-game") -> bool:
	if not configured_config.validate():
		return false
	config = configured_config
	game_id = configured_game_id
	players.clear()
	center_cards.clear()
	claimed_cards.clear()
	turn_number = 1
	global_no_conquest_turns = 0
	last_events.clear()
	for seat_index in range(config.player_count):
		players.append(LootPlayerState.new(
			StringName("player-%d" % (seat_index + 1)),
			seat_index,
			"Player %d" % (seat_index + 1)
		))
	var deck := LootDeck.new(config.seed_value)
	for player in players:
		for _card_index in range(config.cards_per_player()):
			player.hand.append(deck.draw())
		player.sort_hand()
	for _center_index in range(config.center_card_count()):
		center_cards.append(deck.draw())
	while center_cards.size() < LootDeck.CARD_COUNT - (config.player_count * config.cards_per_player()):
		center_cards.append(null)
	var first_player_rng := RandomNumberGenerator.new()
	first_player_rng.seed = config.seed_value + 7919
	active_player_index = first_player_rng.randi_range(0, players.size() - 1)
	turn_state = LootTurnState.new(get_active_player_id())
	return validate_integrity()

func get_active_player_id() -> StringName:
	if players.is_empty():
		return &""
	return players[active_player_index].player_id

func get_active_player() -> LootPlayerState:
	if players.is_empty():
		return null
	return players[active_player_index]

func get_player(player_id: StringName) -> LootPlayerState:
	for player in players:
		if player.player_id == player_id:
			return player
	return null

func get_card_for_reference(reference: LootCardReference) -> LootCard:
	if reference.source == LootCardReference.SOURCE_CENTER:
		if reference.position_index < 0 or reference.position_index >= center_cards.size():
			return null
		return center_cards[reference.position_index]
	var owner := get_player(reference.owner_id)
	if owner == null or reference.position_index < 0 or reference.position_index >= owner.hand.size():
		return null
	return owner.hand[reference.position_index]

func reveal_selection(requester_id: StringName, token: StringName) -> bool:
	last_events.clear()
	return LootCombinationEngine.handle_reveal(self, requester_id, token)

func claim_tris(requester_id: StringName) -> bool:
	last_events.clear()
	return LootCombinationEngine.claim_tris(self, requester_id)

func risk_poker(requester_id: StringName) -> bool:
	last_events.clear()
	return LootCombinationEngine.risk_poker(self, requester_id)

func restore_revealed_cards() -> void:
	turn_state.clear_reveals()

func advance_turn_debug() -> void:
	restore_revealed_cards()
	if players.is_empty():
		return
	active_player_index = (active_player_index + 1) % players.size()
	turn_number += 1
	global_no_conquest_turns += 1
	turn_state = LootTurnState.new(get_active_player_id())

func find_card_by_id(card_id: StringName) -> LootCard:
	for player in players:
		for card in player.hand:
			if card.id == card_id:
				return card
	for card in center_cards:
		if card != null and card.id == card_id:
			return card
	for card in claimed_cards:
		if card.id == card_id:
			return card
	return null

func remove_cards_atomically(cards: Array[LootCard]) -> void:
	var ids: Dictionary = {}
	for card in cards:
		ids[card.id] = true
	for player in players:
		var remaining: Array[LootCard] = []
		for card in player.hand:
			if ids.has(card.id):
				claimed_cards.append(card)
			else:
				remaining.append(card)
		player.hand = remaining
		player.sort_hand()
	for center_index in range(center_cards.size()):
		var center_card := center_cards[center_index]
		if center_card != null and ids.has(center_card.id):
			claimed_cards.append(center_card)
			center_cards[center_index] = null

func configure_debug_layout(player_value_lists: Array, center_values: Array) -> bool:
	if config == null or player_value_lists.size() != config.player_count:
		return false
	var deck := LootDeck.new(config.seed_value)
	var cards_by_value: Dictionary = {}
	for card in deck.get_cards_snapshot():
		var value_cards: Array = cards_by_value.get(card.value, [])
		value_cards.append(card)
		cards_by_value[card.value] = value_cards
	var used: Dictionary = {}
	var selected: Array[LootCard] = []
	for player_index in range(player_value_lists.size()):
		var player := players[player_index]
		player.hand.clear()
		player.trophy_counts = {&"T": 0, &"S": 0, &"P": 0}
		player.conquered_card_count = 0
		for value in player_value_lists[player_index]:
			var value_cards: Array = cards_by_value.get(value, [])
			var card := _take_unused_card(value_cards, used)
			if card == null:
				return false
			player.hand.append(card)
			selected.append(card)
		player.sort_hand()
	center_cards.clear()
	for value in center_values:
		var value_cards: Array = cards_by_value.get(value, [])
		var card := _take_unused_card(value_cards, used)
		if card == null:
			return false
		center_cards.append(card)
		selected.append(card)
	while center_cards.size() < LootDeck.CARD_COUNT - _total_hand_cards():
		center_cards.append(null)
	claimed_cards.clear()
	for card in deck.get_cards_snapshot():
		if not used.has(card.id):
			claimed_cards.append(card)
	active_player_index = 0
	turn_number = 1
	global_no_conquest_turns = 0
	last_events.clear()
	turn_state = LootTurnState.new(get_active_player_id())
	return validate_integrity()

func _take_unused_card(value_cards: Array, used: Dictionary) -> LootCard:
	for card in value_cards:
		if not used.has(card.id):
			used[card.id] = true
			return card
	return null

func _total_hand_cards() -> int:
	var total := 0
	for player in players:
		total += player.hand.size()
	return total

func get_observation(viewer_id: StringName) -> LootPlayerObservation:
	return LootPlayerObservation.from_state(self, viewer_id)

func validate_integrity() -> bool:
	if config == null or players.size() != config.player_count:
		return false
	var ids: Dictionary = {}
	var card_count: int = 0
	for player in players:
		if player.hand.size() > config.cards_per_player():
			return false
		for card in player.hand:
			if card == null or ids.has(card.id):
				return false
			ids[card.id] = true
			card_count += 1
	for card in center_cards:
		if card == null:
			continue
		if ids.has(card.id):
			return false
		ids[card.id] = true
		card_count += 1
	for card in claimed_cards:
		if card == null or ids.has(card.id):
			return false
		ids[card.id] = true
		card_count += 1
	return card_count == LootDeck.CARD_COUNT and ids.size() == LootDeck.CARD_COUNT
