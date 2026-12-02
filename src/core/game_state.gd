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
	if requester_id != get_active_player_id():
		return false
	for reference in LootCardAccessibility.get_available_references(self):
		if reference.token != token:
			continue
		var card := get_card_for_reference(reference)
		if card == null:
			return false
		turn_state.add_reveal(LootRevealRecord.new(card.id, reference.source, reference.owner_id, reference.position_index, card.value))
		return true
	return false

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

func get_observation(viewer_id: StringName) -> LootPlayerObservation:
	return LootPlayerObservation.from_state(self, viewer_id)

func validate_integrity() -> bool:
	if config == null or players.size() != config.player_count:
		return false
	var ids: Dictionary = {}
	var card_count: int = 0
	for player in players:
		if player.hand.size() != config.cards_per_player():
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
