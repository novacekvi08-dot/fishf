extends RigidBody2D

@export var baseSpeed = 5000
var speed
var horDir = 0
var verDir = 0
var fishDir
var tireDir
var rd = RandomNumberGenerator.new()
@onready var fishing = get_parent()
@onready var timer = get_node("Timer")
var buttonDown: bool
var fish
var rod
var tired = 0
var fishHealth
var fishAccel
var difRod
var difHook

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_changeDir()
	z_index = 4096
	timer.timeout.connect(_restart)
	rod = Inventory._getRod()
	fishHealth = fish["rarity"] + 1
	fishAccel = fish["rarity"] - rod["rarity"]
	if fishAccel <= 0:
		fishAccel = 1
	speed = baseSpeed

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	tireDir = Input.get_vector("left", "right", "up", "down")
	buttonDown = (Input.is_action_just_pressed("left") or Input.is_action_just_pressed("right") or Input.is_action_just_pressed("up") or Input.is_action_just_pressed("down"))
	if tireDir == Vector2(0, 0):
		if buttonDown or !timer.is_stopped():
			_fail()
			return
		linear_velocity = Vector2(speed * delta * (fishDir.x + tireDir.x), speed * delta * (fishDir.y + tireDir.y))
	elif tireDir == -fishDir:
		if timer.is_stopped():
			if buttonDown:
				timer.start()
			else:
				tireDir = Vector2(0,0)
		linear_velocity = Vector2(speed * delta * (fishDir.x + tireDir.x), speed * delta * (fishDir.y + tireDir.y))
	elif buttonDown:
		_fail()
		return
	else:
		linear_velocity = Vector2(speed * delta * (fishDir.x), speed * delta * (fishDir.y))

func _changeDir() -> void:
	horDir = rd.randi_range(-1, 2)
	if horDir == 0:
		verDir = -1
	elif horDir == 2:
		horDir = 0
		verDir = 1
	else:
		verDir = 0
	fishDir = Vector2(horDir, verDir)
	
func _changeSpeed() -> void:
	speed += 1000 * fishAccel

func _on_catch_area_area_exited(area: Area2D) -> void:
	if area.name == "FishArea":
		_fail()

func _restart() -> void:
	if tired == fishHealth:
		Inventory._getItem(fish)
		fishing._leave()
	else:
		tired += 1
		position = Vector2(0, 0)
		_changeSpeed()
		_changeDir()
	
func _fail() -> void:
	fishing._leave()
	
