class_name Game
extends Object

const PATH = "user://data.json"
const DEBUG_PATH = "res://data_debug.json"
const DATA_KEY = "unlocked_levels"

static var unlocked_levels : int
static var _debug := true


static func _static_init() -> void:
	var path := DEBUG_PATH if _debug else PATH
	var file := FileAccess.open(path, FileAccess.READ_WRITE if FileAccess.file_exists(path) else FileAccess.WRITE_READ)
	
	var data_in_string := "{ \"unlocked_levels\" : 0 }"
	var content := data_in_string
	
	if FileAccess.get_open_error() == OK:
		content = file.get_as_text()
	else:
		push_error("File access open error. Code: ", FileAccess.get_open_error())
	
	if content.is_empty():
		content = data_in_string
	
	var json := JSON.new()
	var error := json.parse(content)
	
	if error == OK:
		if json.data is not Dictionary:
			push_error("Data is not Object. Expected Object data type.")
			json.parse(data_in_string)
	else:
		push_error(
				"JSON Parse Error: ", 
				json.get_error_message(), 
				" in ", 
				content,
				" at line ",
				json.get_error_line(),
				
		)
		json.parse(data_in_string)
		file.resize(0)
	
	var data := json.data as Dictionary
	var value = data.get_or_add(DATA_KEY, 0)
	
	if not (typeof(value) == TYPE_INT or typeof(value) == TYPE_FLOAT):
		push_error("Invalid value retrieved. Expected number from key '%s'" % DATA_KEY)
		data = { DATA_KEY : 0 }
		value = data[DATA_KEY]
	
	unlocked_levels = value
	file.store_string(JSON.stringify(data, "\t"))
	file.close()
