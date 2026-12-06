extends Node2D

@onready var player = get_node("../Player")
@onready var invSceneAdd = preload("res://scenes/inventory/inventory_add.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _do() -> void:
	player._open_collection(invSceneAdd)
