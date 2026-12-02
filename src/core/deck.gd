class_name LootDeck
extends RefCounted

const MIN_VALUE: int = 1
const MAX_VALUE: int = 12
const COPIES_PER_VALUE: int = 4
const CARD_COUNT: int = 48

var _cards: Array[LootCard] = []
var _draw_index: int = 0
var _seed: int = 0
var _random: RandomNumberGenerator = RandomNumberGenerator.new()

func _init(seed_value: int = 0) -> void:
	reset(seed_value)

func reset(seed_value: int) -> void:
	_seed = seed_value
	_random.seed = seed_value
	_cards.clear()
	_draw_index = 0
	for card_value in range(MIN_VALUE, MAX_VALUE + 1):
		for copy_index in range(COPIES_PER_VALUE):
			var card_id := StringName("v%02d-c%d" % [card_value, copy_index + 1])
			_cards.append(LootCard.new(card_id, card_value, copy_index + 1))
	_shuffle_in_place()

func shuffle(seed_value: int) -> void:
	reset(seed_value)

func draw() -> LootCard:
	if is_empty():
		return null
	var card := _cards[_draw_index]
	_draw_index += 1
	return card

func is_empty() -> bool:
	return _draw_index >= _cards.size()

func remaining_count() -> int:
	return _cards.size() - _draw_index

func total_count() -> int:
	return _cards.size()

func seed_value() -> int:
	return _seed

func get_cards_snapshot() -> Array[LootCard]:
	var snapshot: Array[LootCard] = []
	for card in _cards:
		snapshot.append(card)
	return snapshot

func get_remaining_cards_snapshot() -> Array[LootCard]:
	var snapshot: Array[LootCard] = []
	for index in range(_draw_index, _cards.size()):
		snapshot.append(_cards[index])
	return snapshot

func validate_integrity() -> bool:
	if _cards.size() != CARD_COUNT:
		return false
	var ids: Dictionary = {}
	var values: Dictionary = {}
	for card in _cards:
		if ids.has(card.id):
			return false
		ids[card.id] = true
		if card.value < MIN_VALUE or card.value > MAX_VALUE:
			return false
		values[card.value] = int(values.get(card.value, 0)) + 1
	for card_value in range(MIN_VALUE, MAX_VALUE + 1):
		if int(values.get(card_value, 0)) != COPIES_PER_VALUE:
			return false
	return true

func _shuffle_in_place() -> void:
	for index in range(_cards.size() - 1, 0, -1):
		var swap_index := _random.randi_range(0, index)
		var temporary := _cards[index]
		_cards[index] = _cards[swap_index]
		_cards[swap_index] = temporary
