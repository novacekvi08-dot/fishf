extends Node2D

@onready var timer = get_node("Timer")
@export var end: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.timeout.connect(_leave)
	Save.data.inventory = Inventory.inv
	Save.data.quests = Quests.quests
	Save.data.boosts = Inventory.boosts
	Save._save()
	timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _leave() -> void:
	get_tree().change_scene_to_file(end)
