class_name LevelRootN
extends Node

signal state_changed(new_state: State)

enum State {
	PLAYING,
	WIN,
	LOSE,
}

var state : State = State.PLAYING
var time_passed : float = 0.0
@onready var player : Node2D = get_tree().get_first_node_in_group(&"player")


func _enter_tree() -> void:
	if Game.active_level < 0:
		push_warning("The level is run directly with F6. Error is expected upon restarting and game over.")
	
	get_tree().paused = false


func _ready() -> void:
	GlobalTimer.start() # Resets the tick timer.
	EventBus.player_win.connect(_set_state.bind(State.WIN))
	EventBus.player_died.connect(_set_state.bind(State.LOSE))


func _process(delta: float) -> void:
	time_passed += delta


func _set_state(new_state: State) -> void:
	var finishing : bool = new_state == State.WIN or new_state == State.LOSE
	if finishing and state != State.PLAYING:
		return
	state = new_state
	get_tree().paused = state != State.PLAYING
	if state == State.WIN:
		Game.complete()
		var minute := time_passed / 60 as int
		var seconds := (time_passed as int) % 60
		var miliseconds := (time_passed * 1000 as int) % 1000
		print("Time Passed: %s:%s:%s" % [minute, seconds, miliseconds])
		print("Raw Time: %s" % time_passed)
	state_changed.emit(state)
