extends Control

@onready var next_btn := $VBoxContainer/Next


func _ready() -> void:
	next_btn.visible = Game.active_level < Game.LEVELS.size() - 1


func _on_next_pressed() -> void:
	Game.next_level()


func _on_restart_pressed() -> void:
	Game.replay()


func _on_main_menu_pressed() -> void:
	Game.main_menu()
