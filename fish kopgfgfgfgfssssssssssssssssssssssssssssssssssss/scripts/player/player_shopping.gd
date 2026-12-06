extends Control


@export var end := "res://"
@export var pos: Vector2
@onready var choice = get_node("../ShopChoice")
@onready var invScene = preload("res://scenes/inventory/inventory_sell.tscn")
@onready var invSceneBuy = preload("res://scenes/inventory/inventory_buy.tscn")
@onready var inv
@onready var audio = get_node("AudioStreamPlayer2D")
var shopLocation = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("escape"):
		if shopLocation == 0:
			Position.pos = pos
			get_tree().change_scene_to_file(end)
		else:
			shopLocation = 0
			inv.queue_free()
			choice.visible = true


func _on_buy_pressed() -> void:
	audio.play()
	shopLocation = 2
	inv = invSceneBuy.instantiate()
	add_child(inv)
	inv._show()
	choice.visible = false


func _on_sell_pressed() -> void:
	audio.play()
	shopLocation = 1
	inv = invScene.instantiate()
	add_child(inv)
	inv._show()
	choice.visible = false
