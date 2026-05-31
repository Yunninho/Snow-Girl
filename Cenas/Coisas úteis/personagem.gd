extends CharacterBody2D


var SPEED = 50.0
var JUMP_VELOCITY = -200.0
var gravity = 9.8
@onready var animation = $AnimationPlayer
@onready var sprite = $Sprite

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
		sprite.flip_h = true
		animation.play("Walk")
		
	elif direction == 1:
		velocity.x = SPEED
		sprite.flip_h = false
		animation.play("Walk")
	else:
		velocity.x = 0
		
	if Input.is_action_just_pressed("Attack"):
		animation.play("Attack")
		print("Apertou!")
		

	move_and_slide()
