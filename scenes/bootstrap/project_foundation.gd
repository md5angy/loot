extends Control

const DECK_PLAYGROUND_SCENE: String = "res://scenes/debug/deck_playground.tscn"
const GAME_TABLE_PLAYGROUND_SCENE: String = "res://scenes/debug/game_table_playground.tscn"
const COMBINATION_LAB_SCENE: String = "res://scenes/debug/combination_lab.tscn"

func _ready() -> void:
	%GameTableButton.pressed.connect(_open_game_table)
	%DeckButton.pressed.connect(_open_deck_playground)
	%CombinationLabButton.pressed.connect(_open_combination_lab)
	%ExitButton.pressed.connect(_on_exit_pressed)

func _open_game_table() -> void:
	get_tree().change_scene_to_file(GAME_TABLE_PLAYGROUND_SCENE)

func _open_deck_playground() -> void:
	get_tree().change_scene_to_file(DECK_PLAYGROUND_SCENE)

func _open_combination_lab() -> void:
	get_tree().change_scene_to_file(COMBINATION_LAB_SCENE)

func _on_exit_pressed() -> void:
	get_tree().quit()
