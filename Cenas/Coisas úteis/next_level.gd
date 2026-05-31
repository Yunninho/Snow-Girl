extends Area2D

@export var stats: Stats 
var prox_level = "res://Cenas/Level/level 2.tscn"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.name == "Personagem":
		stats.Habilidade_desbloqueada = true
		get_tree().change_scene_to_file(prox_level)
	pass # Replace with function body.
