extends Node2D

var rd = RandomNumberGenerator.new()
var fishNum
@onready var player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	z_index = 4096
	player = get_parent()
	player.fishing = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
