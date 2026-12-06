extends Control

var slots
var items

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	slots = get_node("GridContainer").get_children()
	items = Inventory.shopItems


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _show() -> void:
	slots[0].item = Inventory.inv[0]
	slots[0]._update()
	var i = 1
	while i < slots.size():
		if items.size() >= i:
			slots[i].item = items[i - 1]
		else:
			slots[i].item = {"name" = "Empty"}
		slots[i]._update()
		i += 1
