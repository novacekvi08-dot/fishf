extends TextureRect

var item
@onready var vis = get_node("ItemVis")
@onready var amount = get_node("Amount")
@onready var level = get_node("Amount2")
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
		level.visible = false
	else:
		vis.visible = true
		vis.texture = load(item["ref"])
		amount.text = str(item["amount"])
		level.text = str(item["level"])


func _on_item_vis_mouse_entered() -> void:
	if item["name"] != "Empty":
		info.visible = true
		info.get_child(0).text = item["name"]
		info.get_child(1).text = "Boost: " + str(item["boost"]) + "$\nCurrent: " + str(item["amount"]) + "\nNext: " + str(item["next"])


func _on_item_vis_mouse_exited() -> void:
	info.visible = false
