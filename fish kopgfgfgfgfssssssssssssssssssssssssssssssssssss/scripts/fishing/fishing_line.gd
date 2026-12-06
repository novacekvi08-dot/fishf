extends Control


@onready var fishing = get_parent()
@onready var catchArea = fishing.get_child(1)
@onready var fish = fishing.get_child(2)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	z_index = 4096


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	queue_redraw()

func _draw() -> void:
	draw_line(catchArea.position, fish.position, Color.BLACK, 1.0)
