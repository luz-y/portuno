extends CharacterBody2D

const COYOTE_TIME = 0.05
const JUMP_BUFFER_TIME = 0.05
const SPEED = 300.0
const JUMP_VELOCITY = -500.0

var floating_time : float = 0.0
var jump_buffer : float = 0.0
@onready var sprite := $Sprite2D
@onready var jump_pad_detector := $JumpPadDetector


func _ready() -> void:
	EventBus.player_died.connect(_player_died)
	EventBus.player_win.connect(_player_win)


func _physics_process(delta: float) -> void:
	# Add the gravity. Clamp so it doesn't accelerate infinitely
	if not is_on_floor():
		if floating_time > 0.0:
			floating_time -= delta
		else:
			velocity += get_gravity() * delta
			velocity.y = minf(velocity.y, 800)
			sprite.frame = 1
	else:
		floating_time = COYOTE_TIME
		sprite.frame = 0
	
	if jump_buffer > 0.0:
		jump_buffer -= delta
	
	if Input.is_action_pressed("up"):
		jump_buffer = JUMP_BUFFER_TIME
	
	# Handle jump. Ends coyote time instantly
	if (jump_buffer > 0.0 or jump_pad_detector.is_on_jump_pad) and floating_time > 0.0:
		velocity.y = JUMP_VELOCITY * 1.5 if jump_pad_detector.is_on_jump_pad else JUMP_VELOCITY
		floating_time = 0.0
		jump_buffer = 0.0
	
	if Input.is_action_pressed("down"): # Fall from one way
		# Can be used to fall through one tile gap easily.
		floating_time = 0.0
		collision_mask &= ~(1 << 7)
	else:
		collision_mask |= (1 << 7)
	
	# Left and Right movement
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	move_and_slide()


func _player_died() -> void:
	print("Dead")


func _player_win() -> void:
	print("Win")
