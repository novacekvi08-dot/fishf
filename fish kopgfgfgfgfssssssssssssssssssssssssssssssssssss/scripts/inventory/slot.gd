extends TextureRect

var item
@onready var vis = get_node("ItemVis")
@onready var amount = get_node("Amount")
@onready var price = get_node("Price")
@onready var info = get_node("Info")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _update() -> void:
	if item["name"] == "Empty":
		vis.visible = false
		amount.visible = false
		price.visible = false
	else:
		vis.visible = true
		vis.texture = load(item["ref"])
		amount.text = str(item["amount"])
		if item["price"] > 0:
			price.text = str(item["price"]) + "$"
		else:
			price.visible = false
			


func _on_item_vis_mouse_entered() -> void:
	if item["name"] != "Empty":
		info.visible = true
		info.get_child(0).text = item["name"]
		info.get_child(1).text = "Type: " + Inventory._getType(item) + "\nRarity: " + Inventory._getRarity(item) + "\nLevel: " + str(item["rarity"])


func _on_item_vis_mouse_exited() -> void:
	info.visible = false
