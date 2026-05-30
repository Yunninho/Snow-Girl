extends CharacterBody2D


var SPEED = 100.0
var JUMP_VELOCITY = -200.0
var gravity = 9.8

func _physics_process(delta: float) -> void:
	
	# Add the gravity.
	if not is_on_floor():
		velocity.y += gravity

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, dydsdwaaou should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")
	
	if direction == -1:
		velocity.x = -SPEED
	elif direction == 1:
		velocity.x = SPEED
	else:
		velocity.x = 0

	move_and_slide()
