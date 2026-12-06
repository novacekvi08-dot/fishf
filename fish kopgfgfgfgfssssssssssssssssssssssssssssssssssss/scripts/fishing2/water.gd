extends Node2D


@onready var player = get_node("../Player")
@onready var cam = player.get_node("Camera2D")
var fishScene = preload("res://scenes/fishing2/fishing2.tscn")
var fish

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _do() -> void:
	fish = fishScene.instantiate()
	cam.add_child(fish)
	fish.player = player
	player.canWalk = false
