extends AnimatableBody2D

## Projectile speed.
## [b]Warning:[/b] Do not set it too fast. 
@export var speed : float = 256
## Projectile time to live before despawning.
@export var time_to_live : float = 5.0
@onready var timer := $Timer


func _ready() -> void:
	timer.start(time_to_live)


func _physics_process(delta: float) -> void:
	var velocity := Vector2(0, -speed)
	var collider := move_and_collide(velocity.rotated(rotation) * delta)
	
	if collider:
		queue_free()


func _on_hitbox_body_entered() -> void:
	queue_free()


func _on_hitbox_area_entered() -> void:
	EventBus.player_died.emit()
	queue_free()


func _on_timer_timeout() -> void:
	queue_free()
