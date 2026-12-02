extends SceneTree

const Deck = preload("res://src/core/deck.gd")

var _failures: Array[String] = []

func _init() -> void:
	_test_card_count()
	_test_all_values_present()
	_test_four_copies_per_value()
	_test_unique_ids()
	_test_same_seed_reproducibility()
	_test_different_seed_changes_order()
	_test_shuffle_preserves_cards()
	_test_draw()
	_test_exhaustion()
	_test_no_unwanted_mutation()
	if _failures.is_empty():
		print("Deck tests: PASS (10 checks)")
		quit(0)
	else:
		for failure in _failures:
			push_error(failure)
		quit(1)

func _test_card_count() -> void:
	var deck = Deck.new(101)
	_assert_equal(deck.total_count(), 48, "card count")
	_assert_true(deck.validate_integrity(), "initial integrity")

func _test_all_values_present() -> void:
	var deck = Deck.new(102)
	var counts: Dictionary = {}
	for card in deck.get_cards_snapshot():
		counts[card.value] = int(counts.get(card.value, 0)) + 1
	_assert_equal(counts.size(), 12, "value count")

func _test_four_copies_per_value() -> void:
	var deck = Deck.new(102)
	var counts: Dictionary = {}
	for card in deck.get_cards_snapshot():
		counts[card.value] = int(counts.get(card.value, 0)) + 1
	for value in range(1, 13):
		_assert_equal(int(counts.get(value, 0)), 4, "copies for value %d" % value)

func _test_unique_ids() -> void:
	var deck = Deck.new(103)
	var ids: Dictionary = {}
	for card in deck.get_cards_snapshot():
		ids[card.id] = int(ids.get(card.id, 0)) + 1
	for card_id in ids:
		_assert_equal(int(ids[card_id]), 1, "unique id %s" % card_id)

func _test_same_seed_reproducibility() -> void:
	var first = Deck.new(4242)
	var second = Deck.new(4242)
	_assert_equal(_ids(first), _ids(second), "same seed order")

func _test_different_seed_changes_order() -> void:
	var first = Deck.new(4242)
	var second = Deck.new(4243)
	_assert_true(_ids(first) != _ids(second), "different seed order")

func _test_shuffle_preserves_cards() -> void:
	var deck = Deck.new(104)
	var before := _sorted_ids(deck.get_cards_snapshot())
	deck.shuffle(999)
	var after := _sorted_ids(deck.get_cards_snapshot())
	_assert_equal(before, after, "shuffle preserves cards")
	_assert_true(deck.validate_integrity(), "shuffle integrity")

func _test_draw() -> void:
	var deck = Deck.new(105)
	var drawn: Array[StringName] = []
	while not deck.is_empty():
		var card = deck.draw()
		drawn.append(card.id)
	_assert_equal(drawn.size(), 48, "draw count")

func _test_exhaustion() -> void:
	var deck = Deck.new(105)
	while not deck.is_empty():
		deck.draw()
	_assert_equal(deck.remaining_count(), 0, "remaining after draw")
	_assert_true(deck.draw() == null, "draw exhausted deck")

func _test_no_unwanted_mutation() -> void:
	var deck = Deck.new(106)
	var snapshot := _ids(deck)
	var copied := deck.get_cards_snapshot()
	copied.clear()
	_assert_equal(_ids(deck), snapshot, "snapshot does not mutate deck")
	_assert_equal(deck.remaining_count(), 48, "snapshot keeps draw index")

func _ids(deck) -> Array[StringName]:
	var result: Array[StringName] = []
	for card in deck.get_cards_snapshot():
		result.append(card.id)
	return result

func _sorted_ids(cards: Array[LootCard]) -> Array[StringName]:
	var result: Array[StringName] = []
	for card in cards:
		result.append(card.id)
	result.sort()
	return result

func _assert_true(condition: bool, label: String) -> void:
	if not condition:
		_failures.append("FAIL: %s" % label)

func _assert_equal(actual: Variant, expected: Variant, label: String) -> void:
	if actual != expected:
		_failures.append("FAIL: %s (actual=%s expected=%s)" % [label, actual, expected])
