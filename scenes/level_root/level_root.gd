class_name LevelRoot
extends Node

signal state_changed(new_state: State)

enum State {
	PLAYING,
	WIN,
	LOSE,
}

## Death trigger for player's Y position is larger than this.
@export var fall_death_trigger : float = 2048.0
var state : State = State.PLAYING
@onready var player : Node2D = get_tree().get_first_node_in_group(&"player")


func _enter_tree() -> void:
	if Game.active_level < 0:
		push_warning("The level is run directly with F6. Error is expected upon restarting and game over.")
	
	get_tree().paused = false


func _ready() -> void:
	GlobalTimer.start() # Resets the tick timer.
	EventBus.player_win.connect(_set_state.bind(State.WIN))
	EventBus.player_died.connect(_set_state.bind(State.LOSE))


func _physics_process(_delta: float) -> void:
	if state != State.PLAYING:
		return
	
	if player.global_position.y >= fall_death_trigger:
		EventBus.player_died.emit()


func _set_state(new_state: State) -> void:
	var finishing : bool = new_state == State.WIN or new_state == State.LOSE
	if finishing and state != State.PLAYING:
		return
	state = new_state
	get_tree().paused = state != State.PLAYING
	if state == State.WIN:
		Game.complete()
	state_changed.emit(state)
