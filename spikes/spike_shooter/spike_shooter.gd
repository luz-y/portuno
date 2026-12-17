extends Node2D

const PROJECTILE = preload("uid://yhvv3x7shrv1")

## Sets fire rate in form of delay in tick before firing.
@export_range(1, 600) var fire_delay : int = 10
## To immediately shoot after spawning.
@export var shoot_on_ready : bool = false
## Projectile travel speed.
## [b]Warning:[/b] Do not set it too fast. 
@export var projectile_speed : float = 256
## Projectile time to live before despawning.
@export var projectile_time_to_live : float = 10.0
var tick_left : int
@onready var muzzle := $Muzzle


func _ready() -> void:
	GlobalTimer.timeout.connect(_tick)
	tick_left = fire_delay
	
	if shoot_on_ready:
		_shoot.call_deferred()


func _tick() -> void:
	tick_left -= 1
	
	if tick_left <= 0:
		_shoot()
		tick_left = fire_delay


func _shoot() -> void:
	var spike : Node2D = PROJECTILE.instantiate()
	spike.global_transform = muzzle.global_transform
	spike.time_to_live = projectile_time_to_live
	spike.speed = projectile_speed
	get_tree().current_scene.add_child(spike)
