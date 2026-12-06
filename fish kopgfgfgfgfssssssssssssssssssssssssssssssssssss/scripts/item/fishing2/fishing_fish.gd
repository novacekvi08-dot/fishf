extends RigidBody2D

var rd = RandomNumberGenerator.new()
var startpos
var startdir
@export var speed = 10000
var caught = false
@onready var sprite = get_node("Sprite2D")
var caughtsprite = "res://assets/SpritesPNG/QTEHitterSprite2.png"
var normsprite = "res://assets/SpritesPNG/QTEHitterSprite1.png"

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
	
func _changeDir() -> void:
	startdir = rd.randi_range(0, 1)
	if startdir == 0:
		startdir = -1

func _restart() -> void:
	startpos = rd.randi_range(350, 450)
	_changeDir()
	position.x = startpos * startdir

func _flash() -> void:
	sprite.texture = load(caughtsprite)
