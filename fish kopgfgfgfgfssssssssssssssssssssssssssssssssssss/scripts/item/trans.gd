extends Node2D


@export var end := "ref"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_node("deletets").queue_free()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _do() -> void:
	get_tree().change_scene_to_file(end)
