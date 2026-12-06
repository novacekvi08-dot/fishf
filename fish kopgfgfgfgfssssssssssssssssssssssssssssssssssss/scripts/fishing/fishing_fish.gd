extends RigidBody2D

var rd = RandomNumberGenerator.new()
var startpos
var startdir
@export var speed = 10000
var tireMode = false
@onready var timer = get_node("Timer")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	startpos = rd.randi_range(350, 450)
	_changeDir()
	position.x = startpos * startdir

func _process(delta: float) -> void:
	pass
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	linear_velocity = Vector2(speed * delta * -startdir, 0)


func _on_bar_area_exited(area: Area2D) -> void:
	pass # Replace with function body.
	
func _changeDir() -> void:
	startdir = rd.randi_range(0, 1)
	if startdir == 0:
		startdir = -1
