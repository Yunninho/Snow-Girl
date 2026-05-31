extends TileMapLayer
@export var stats: Stats
var player_scene = preload("res://Cenas/Coisas úteis/personagem.tscn")
var boss_scene = preload("res://Cenas/Coisas úteis/Boss1.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	spawn_player()
	spawn_boss()
	pass # Replace with function body.

func spawn_player():
		var player = player_scene.instantiate()
		player.position = Vector2(200,200)
		add_child(player)

func spawn_boss():
		var spawn = $Spawn
		var boss = boss_scene.instantiate()
		boss.global_position = spawn.global_position
		add_child(boss)
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_child_entered_tree(node: Node) -> void:
	pass # Replace with function body.
