extends CanvasLayer

const COMPLETION : PackedScene = preload("uid://bh1myg16ettkl")
const GAME_OVER : PackedScene = preload("uid://du3o55ex3x50n")

@onready var pause_menu : Control = $PauseMenu


func _on_level_root_state_changed(new_state: LevelRoot.State) -> void:
	if new_state == LevelRoot.State.PLAYING:
		return
	
	if is_instance_valid(pause_menu):
		pause_menu.queue_free()
	
	match new_state:
		LevelRoot.State.WIN:
			add_child(COMPLETION.instantiate())
		LevelRoot.State.LOSE:
			add_child(GAME_OVER.instantiate())
