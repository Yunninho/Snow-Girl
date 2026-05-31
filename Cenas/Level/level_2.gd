extends TileMapLayer

var player_scene = preload("res://Cenas/Coisas úteis/personagem.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_player()
	pass # Replace with function body.

func spawn_player():
		var player = player_scene.instantiate()
		player.position = Vector2(200,200)
		add_child(player)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
