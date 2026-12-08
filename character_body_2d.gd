extends CharacterBody2D

const SPEED = 300.0

@onready var rocket = $Rocket
@onready var rocket_exhaust = $Rocket/RocketExuast
@onready var rocket_sound = $Rocket/RocketSound
func _physics_process(delta: float) -> void:
	var direction := Input.get_axis("ui_left", "ui_right")
	var directionV := Input.get_axis("ui_up", "ui_down")

	# Horizontal movement
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# Vertical movement
	if directionV:
		velocity.y = directionV * SPEED
	else:
		velocity.y = move_toward(velocity.y, 0, SPEED)

	# Exhaust on while moving
	rocket_exhaust.emitting = velocity.length() > 0
	rocket_sound.playing = velocity.length() > 0

	# Point rocket in direction of travel
	if velocity.length() > 0:
		rocket.rotation = velocity.angle() + deg_to_rad(90)

	move_and_slide()
