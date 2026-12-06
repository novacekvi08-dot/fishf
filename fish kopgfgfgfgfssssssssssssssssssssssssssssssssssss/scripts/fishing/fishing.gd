extends Node2D

@onready var player = get_parent().get_parent()
@onready var timer = get_node("Timer")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	z_index = 4095
	position = Vector2(position.x, position.y - 200)
	timer.timeout.connect(_exit)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _leave() -> void:
	var i = 0
	while i < get_child_count():
		var c = get_child(i)
		if c != timer:
			c.queue_free()
		i += 1
	timer.start()

func _exit() -> void:
	player.canWalk = true
	queue_free()
