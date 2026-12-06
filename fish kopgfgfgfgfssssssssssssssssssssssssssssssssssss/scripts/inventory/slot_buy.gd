extends TextureRect

var item
@onready var vis = get_node("ItemVis")
@onready var price = get_node("Price")
@onready var button = get_node("Button")
@onready var info = get_node("Info")
@onready var audio = get_node("AudioStreamPlayer2D")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _update() -> void:
	if item["name"] == "Empty":
		vis.visible = false
		price.visible = false
		button.visible = false
	else:
		vis.visible = true
		button.visible = true
		vis.texture = load(item["ref"])
		price.text = str(item["buyprice"]) + "$"


func _on_button_pressed() -> void:
	if item["name"] != "Empty":
		audio.play()
		if item["buyprice"] <= Inventory.inv[0]["amount"]:
			Inventory._getItem(item)
			Inventory._loseItem({"name" = "Money", "amount" = item["buyprice"]})
			get_parent().get_parent()._show()


func _on_button_mouse_entered() -> void:
	if item["name"] != "Empty":
		info.visible = true
		info.get_child(0).text = item["name"]
		info.get_child(1).text = "Type: " + Inventory._getType(item) + "\nRarity: " + Inventory._getRarity(item) + "\nLevel: " + str(item["rarity"])


func _on_button_mouse_exited() -> void:
	info.visible = false
