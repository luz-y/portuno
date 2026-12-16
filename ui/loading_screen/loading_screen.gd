class_name LoadingScreen
extends Control

var target : String
var progress : Array[float] = []
@onready var progress_bar : ProgressBar = $ProgressBar


func _ready() -> void:
	ResourceLoader.load_threaded_request(target)


func _process(_delta: float) -> void:
	var status = ResourceLoader.load_threaded_get_status(target, progress)
	if status == ResourceLoader.THREAD_LOAD_LOADED:
		var result : PackedScene = ResourceLoader.load_threaded_get(target)
		get_tree().change_scene_to_packed(result)
		queue_free()
	elif status == ResourceLoader.THREAD_LOAD_IN_PROGRESS:
		progress_bar.value = progress[0]
	else:
		push_error("Fail to transition: %s. Check ResourceLoader.ThreadLoadStatus" % status)
		queue_free()
		Game.main_menu()


func _input(_event: InputEvent) -> void:
	get_viewport().set_input_as_handled()
