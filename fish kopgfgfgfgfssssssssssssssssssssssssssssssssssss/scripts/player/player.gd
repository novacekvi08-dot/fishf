extends CharacterBody2D

@export var speed := 1000
@export var walk := "ref"
@export var catch := "ref"
@onready var audio = get_node("AudioStreamPlayer2D")
@onready var invScene = preload("res://scenes/inventory/inventory.tscn")
@onready var sprite = get_node("AnimatedSprite2D")
@onready var quit = get_node("Quit")
@onready var text = get_node("Label")

var canWalk := true
var openInv := false
var openCol := false
var inv
var lastDir = Vector2.DOWN
var movement
var collect
var fishing = false
var leaving = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = Position.pos
	quit.timeout.connect(_leave)

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("inventory") and !openInv and canWalk:
		inv = invScene.instantiate()
		add_child(inv)
		inv._show()
		canWalk = false
		openInv = true
	elif Input.is_action_just_pressed("quit_inventory") and inv != null:
		inv.queue_free()
		canWalk = true
		openInv = false
	if Input.is_action_just_pressed("quit_inventory") and collect != null:
		collect.queue_free()
		canWalk = true
		openCol = false
	if Input.is_action_just_pressed("escape") and canWalk:
		if !leaving:
			text.visible = true
			quit.start()
			leaving = true
		else:
			get_tree().quit()
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if canWalk:
		movement = Input.get_vector("left", "right", "up", "down")
		_play_walk(movement)
		if movement.x != 0 or movement.y != 0:
			lastDir = movement
		velocity = movement * speed * delta
		move_and_slide()
		if movement == Vector2(0,0):
			_play_idle(lastDir)
	else:
		_play_idle(lastDir)

func _play_walk(direction: Vector2) -> void:
	if direction.x < 0:
		sprite.play("walk_left")
	elif direction.x > 0:
		sprite.play("walk_right")
	elif direction.y > 0:
		sprite.play("walk_down")
	elif direction.y < 0:
		sprite.play("walk_up")
	
		
func _play_idle(direction: Vector2) -> void:
	if !fishing:
		if direction.x < 0:
			sprite.play("idle_left")
		elif direction.x > 0:
			sprite.play("idle_right")
		elif direction.y > 0:
			sprite.play("idle_down")
		elif direction.y < 0:
			sprite.play("idle_up")
	else:
		sprite.play("fishing")
	
func _open_collection(col: Variant) -> void:
	if !openCol:
		collect = col.instantiate()
		add_child(collect)
		collect._show()
		canWalk = false
		openCol = true


func _on_animated_sprite_2d_animation_looped() -> void:
	if !audio.playing and sprite.animation.contains("walk"):
		audio.stream = load(walk)
		audio.play()

func _leave() -> void:
	text.visible = false
	leaving = false
