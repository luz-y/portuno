extends Node
## Singleton that holds list of levels, load and save data, load an play level
## and track current active level.

const PATH = "user://data.json"
const DEBUG_PATH = "user://data_debug.json"
const DATA_KEY = "unlocked_levels"
const LEVELS = [
	"uid://c0voc82jcfhpd",
	"uid://bmsnnfokvmrdr",
	"uid://bmfgbyuqp2j56",
]
const MAIN : String = "uid://c4k6ye3lwvv06"
const LOADING_SCREEN = preload("uid://cekjjhae4atap")

## Unlocked levels. From 0 to amount of registered levels.
var unlocked_levels : int = 0
## Currently active level. Negative numbers represent not playing.
var active_level : int = -1
var _debug := true # Switch between using debug and release data while in development mode.

# Load in advance. Create file if not exist.
func _enter_tree() -> void:
	var path := DEBUG_PATH if _debug else PATH
	var file := FileAccess.open(path, FileAccess.READ_WRITE if FileAccess.file_exists(path) else FileAccess.WRITE_READ)
	
	var default_string := "{ \"%s\" : 0 }" % DATA_KEY
	var content := default_string
	
	if file != null:
		content = file.get_as_text()
	else:
		var code := FileAccess.get_open_error()
		push_error("File access open error : %s (%s)" % [error_string(code), code])
		# Should not close and reopen file as it may have been OS permission
		# issue. So cleanly exits instead.
		OS.alert("File access open error:\n%s (%s)" % [error_string(code), code], "Fatal error")
		get_tree().quit(code)
		return
	
	if content.is_empty():
		content = default_string
	
	var json := JSON.new()
	var error := json.parse(content)
	
	if error == OK:
		if json.data is not Dictionary:
			push_error("Data is not Object. Expected Object data type.")
			json.parse(default_string)
	else:
		push_error( # Possibly redundant lines as engine already push same error.
				"JSON Parse Error: ", 
				json.get_error_message(), 
				" in ", 
				content,
				" at line ",
				json.get_error_line(),
		)
		json.parse(default_string)
	
	var data : Dictionary = json.data
	var value = data.get_or_add(DATA_KEY, 0)
	
	if typeof(value) not in [TYPE_INT, TYPE_FLOAT]:
		push_error("Invalid value retrieved. Expected number from key '%s'. Progression has been resetted." % DATA_KEY)
		data = { DATA_KEY : 0 }
		value = data[DATA_KEY]
	
	unlocked_levels = clampi(int(value), 0, LEVELS.size() - 1)
	file.resize(0) # Truncate before store to prevent extra bytes and parse error.
	file.store_string(JSON.stringify(data, "\t"))
	file.close()


## Load a level with given level number. Does not validate if it exceeds unlocked
## levels deliberately.
func play(level: int) -> void:
	if active_level >= 0:
		push_error("Cannot PLAY a level WHILE currently playing.")
		return
	
	if level < 0:
		push_error("Expected 0 or more in level parameter.")
		return
	
	if LEVELS.size() < level + 1:
		push_error("Given level exceeds amount of registered levels.")
		return
	
	_load_level(level)


## Reload the current level. Fails if currently not playing any level.
func replay() -> void:
	if active_level <= -1:
		push_error("Cannot REPLAY a level WHILE NOT currently playing.")
		return
	# Loading screen might be unnecessary.
	get_tree().reload_current_scene()


## Save game progression. Only increase the unlocked levels number. Will not increment
## if [member active_level] is not equal to [member unlocked_levels]. Will perform
## write operation anyway unless there is an error doing the operation it will
## stop and exits instead.
func complete() -> void:
	if active_level < 0:
		push_error("Cannot COMPLETE a level WHILE NOT currently playing.")
		return
	
	if active_level == unlocked_levels:
		unlocked_levels = clampi(unlocked_levels + 1, 0, LEVELS.size() - 1)
	
	var path := DEBUG_PATH if _debug else PATH
	var file := FileAccess.open(path, FileAccess.WRITE)
	
	if file == null:
		var code := FileAccess.get_open_error()
		push_error("File access open error : %s (%s)" % [error_string(code), code])
		OS.alert("File access open error:\n%s (%s)" % [error_string(code), code], "Fatal error")
		get_tree().quit(code)
		return
	
	file.store_string(JSON.stringify({ DATA_KEY : unlocked_levels}, "\t"))
	file.close()


## Load the next level. Fails if its not currently playing or current
## level is the final one.
func next_level() -> void:
	if active_level < 0:
		push_error("Cannot CONTINUE to next level WHILE NOT playing")
		return
	
	if active_level >= LEVELS.size() - 1:
		push_error("There is no next level to continue to.")
		return
	
	_load_level(active_level + 1)


## Resets progress by doing write operation.
## This means it create the file automatically if it does not exists.
## [b]Note:[/b] Restart is required for it to take effect after resetting.
func reset_progress() -> void:
	var file := FileAccess.open(DEBUG_PATH if _debug else PATH, FileAccess.WRITE)
	
	if file == null:
		var code := FileAccess.get_open_error()
		push_error("File access open error : %s (%s)" % [error_string(code), code])
		OS.alert("File access open error:\n%s (%s)" % [error_string(code), code], "Fatal error")
		return
	
	file.close()


## Helper method to change to main menu.
func main_menu() -> void:
	# I think loading screen is unnecessary here so it should be fine.
	# Also the scene is expected to unpause upon ready or entering tree.
	get_tree().change_scene_to_file(MAIN)
	active_level = -1


func _load_level(level: int) -> void:
	active_level = level
	
	var loading_screen : LoadingScreen = LOADING_SCREEN.instantiate()
	loading_screen.target = LEVELS[active_level]
	get_tree().root.add_child(loading_screen)
