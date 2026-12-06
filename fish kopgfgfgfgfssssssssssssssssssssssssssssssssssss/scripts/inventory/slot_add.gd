extends TextureRect

var item
@onready var vis = get_node("ItemVis")
@onready var amount = get_node("Amount")
@onready var button = get_node("Button")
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
		button.visible = false
	else:
		vis.visible = true
		button.visible = true
		vis.texture = load(item["ref"])
		amount.text = str(item["amount"])


func _on_button_pressed() -> void:
	if item["name"] != "Empty" and item["type"] == 4:
		if item["name"].contains("Group A"):
			Inventory.aNum += 1
			Inventory.boosts[0]["amount"] += 1
			if Inventory.aNum == Inventory.aNext:
				Inventory.aNext = Inventory.aNum + 5
				Inventory.boosts[0]["next"] += 5
				Inventory.boosts[0]["level"] += 1
				Inventory.boosts[0]["boost"] = Inventory.boosts[0]["level"] * 2
		elif item["name"].contains("Group B"):
			Inventory.bNum += 1
			Inventory.boosts[1]["amount"] += 1
			if Inventory.bNum == Inventory.bNext:
				Inventory.bNext = Inventory.bNum + 5
				Inventory.boosts[2]["next"] += 5
				Inventory.boosts[1]["level"] += 1
				Inventory.boosts[1]["boost"] = Inventory.boosts[1]["level"] * 2
		else:
			Inventory.cNum += 1
			Inventory.boosts[2]["amount"] += 1
			if Inventory.cNum == Inventory.cNext:
				Inventory.cNext = Inventory.cNum + 5
				Inventory.boosts[2]["next"] += 5
				Inventory.boosts[2]["level"] += 1
				Inventory.boosts[2]["boost"] = Inventory.boosts[2]["level"] * 2
		Inventory._loseItem({"name" = item["name"], "amount" = 1})
		get_parent().get_parent()._show()


func _on_button_mouse_entered() -> void:
		if item["name"] != "Empty":
			info.visible = true
			info.get_child(0).text = item["name"]
			info.get_child(1).text = "Type: " + Inventory._getType(item) + "\nRarity: " + Inventory._getRarity(item) + "\n Level: " + str(item["rarity"])


func _on_button_mouse_exited() -> void:
	info.visible = false
