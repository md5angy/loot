extends SceneTree

const HUB_SCENE: String = "res://scenes/bootstrap/project_foundation.tscn"
const DECK_SCENE: String = "res://scenes/debug/deck_playground.tscn"
const GAME_TABLE_SCENE: String = "res://scenes/debug/game_table_playground.tscn"
const COMBINATION_LAB_SCENE: String = "res://scenes/debug/combination_lab.tscn"

var _failures: Array[String] = []

func _init() -> void:
	call_deferred("_run_navigation_checks")

func _run_navigation_checks() -> void:
	_assert_true(ResourceLoader.exists(HUB_SCENE), "hub scene exists")
	_assert_true(ResourceLoader.exists(DECK_SCENE), "deck scene exists")
	_assert_true(ResourceLoader.exists(GAME_TABLE_SCENE), "game table scene exists")
	_assert_true(ResourceLoader.exists(COMBINATION_LAB_SCENE), "combination lab scene exists")
	await _open_and_check(HUB_SCENE, "hub opens")
	await _open_and_check(DECK_SCENE, "deck opens")
	await _open_and_check(HUB_SCENE, "return to hub after deck")
	await _open_and_check(GAME_TABLE_SCENE, "game table opens")
	await _open_and_check(HUB_SCENE, "return to hub after game table")
	await _open_and_check(COMBINATION_LAB_SCENE, "combination lab opens")
	await _open_and_check(HUB_SCENE, "return to hub after combination lab")
	await _open_and_check(DECK_SCENE, "repeated deck navigation")
	await _open_and_check(GAME_TABLE_SCENE, "repeated game table navigation")
	await _open_and_check(HUB_SCENE, "repeated hub navigation")
	if _failures.is_empty():
		print("Navigation tests: PASS (10 transitions)")
		quit(0)
	else:
		for failure in _failures:
			push_error(failure)
		quit(1)

func _open_and_check(scene_path: String, label: String) -> void:
	var result := change_scene_to_file(scene_path)
	_assert_equal(result, OK, "%s request" % label)
	await process_frame
	await process_frame
	_assert_true(current_scene != null and current_scene.scene_file_path == scene_path, label)

func _assert_true(condition: bool, label: String) -> void:
	if not condition:
		_failures.append("FAIL: %s" % label)

func _assert_equal(actual: Variant, expected: Variant, label: String) -> void:
	if actual != expected:
		_failures.append("FAIL: %s (actual=%s expected=%s)" % [label, actual, expected])
