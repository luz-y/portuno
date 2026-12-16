extends Control


func _enter_tree() -> void:
	get_tree().paused = false # Unpause early.


func _on_button_pressed(source: BaseButton) -> void:
	Game.play(source.get_index())
