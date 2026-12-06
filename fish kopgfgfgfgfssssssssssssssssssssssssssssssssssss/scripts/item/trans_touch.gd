extends Node2D

@export var end := "ref"
@export var pos: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_node("deletets").queue_free()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _do() -> void:
	Position.pos = pos
	get_tree().change_scene_to_file(end)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		_do()
