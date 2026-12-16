extends Control


func _on_restart_pressed() -> void:
	Game.replay()


func _on_main_menu_pressed() -> void:
	Game.main_menu()
