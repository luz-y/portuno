extends Control

var level_button := preload("uid://64gpfxi1rg73")
@onready var main := $Main
@onready var level_selection := $LevelSelection
@onready var level_grid := $LevelSelection/ScrollContainer/GridContainer
@onready var reset_window := $ResetWindow


func _enter_tree() -> void:
	get_tree().paused = false


func _ready() -> void:
	for i in range(Game.LEVELS.size()):
		var btn : Button = level_button.instantiate()
		btn.text = str(i + 1)
		if i <= Game.unlocked_levels:
			btn.pressed.connect(_on_level_button_pressed, CONNECT_APPEND_SOURCE_OBJECT)
			btn.disabled = false
			btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		level_grid.add_child(btn)


func _on_level_button_pressed(button: BaseButton) -> void:
	Game.play(button.get_index())


func _on_play_pressed() -> void:
	main.hide()
	level_selection.show()


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_close_pressed() -> void:
	level_selection.hide()
	main.show()


func _on_reset_pressed() -> void:
	Game.reset_progress()
	
	for node in get_children():
		if node == reset_window:
			continue
		if node is CanvasItem:
			node.hide()
	
	reset_window.show()
