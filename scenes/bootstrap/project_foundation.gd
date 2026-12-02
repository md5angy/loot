extends Control

const DECK_PLAYGROUND_SCENE: String = "res://scenes/debug/deck_playground.tscn"
const GAME_TABLE_PLAYGROUND_SCENE: String = "res://scenes/debug/game_table_playground.tscn"

func _ready() -> void:
	%GameTableButton.pressed.connect(_open_game_table)
	%DeckButton.pressed.connect(_open_deck_playground)
	%ExitButton.pressed.connect(_on_exit_pressed)

func _open_game_table() -> void:
	get_tree().change_scene_to_file(GAME_TABLE_PLAYGROUND_SCENE)

func _open_deck_playground() -> void:
	get_tree().change_scene_to_file(DECK_PLAYGROUND_SCENE)

func _on_exit_pressed() -> void:
	get_tree().quit()
