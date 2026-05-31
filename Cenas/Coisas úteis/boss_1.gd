extends CharacterBody2D

const SPEED = 60
var direction = 1
var gravity = 9.8
var player = null

@onready var Right = $Right
@onready var Left = $Left
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if not is_on_floor():
		velocity.y += gravity
		
	
	if player == null:
		player = get_tree().get_first_node_in_group("Player")
	
	if player != null:
		direction = position.direction_to(player.position)
	
	velocity.x += delta*direction.x*SPEED
		
	move_and_slide()
	pass
