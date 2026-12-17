extends Control


func _ready() -> void:
	visible = get_tree().paused


func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_tree().paused = not get_tree().paused
		visible = get_tree().paused


func _on_restart_pressed() -> void:
	Game.replay()


func _on_main_menu_pressed() -> void:
	Game.main_menu()


func _on_resume_pressed() -> void:
	get_tree().paused = false
	hide()
