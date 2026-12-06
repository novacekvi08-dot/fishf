extends Button

@export var end: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	Save._load()
	if Save.data.test:
		Inventory.inv = Save.data.inventory
		Quests.quests = Save.data.quests
		Inventory.boosts = Save.data.boosts
		get_tree().change_scene_to_file(end)
