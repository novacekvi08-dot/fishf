extends Node2D


@onready var player = get_parent().get_parent()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	z_index = 4096
	pass
	player.fishing = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
