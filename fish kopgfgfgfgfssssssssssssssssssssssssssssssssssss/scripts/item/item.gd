extends Node2D

@export var item: Dictionary[StringName, Variant] = {
"name" = "Fish", 
"ref" = "res://assets/items/PlaceholderFish.png",
"amount" = 1,
"type" = 4,
"rarity" = 0,
"price" = 10}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_node("Sprite2D").texture = load(item["ref"])


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _do() -> void:
		Inventory._getItem(item)
		queue_free()
	
