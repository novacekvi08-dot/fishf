extends Button

@export var startInv: Array[Dictionary] = [
	{"name" = "Money",
	"ref" = "res://assets/items/PlaceholderMoney.png",
	"amount" = 0,
	"type" = 0,
	"rarity" = 0,
	"price" = 0},
	{"name" = "Rod",
	"ref" = "res://assets/items/PlaceholderRod.png",
	"amount" = 1,
	"type" = 1,
	"rarity" = 1,
	"price" = 0},
	{"name" = "Hook",
	"ref" = "res://assets/items/PlaceholderHook.png",
	"amount" = 1,
	"type" = 2,
	"rarity" = 1,
	"price" = 0},
	{"name" = "Bait",
	"ref" = "res://assets/items/PlaceholderBait.png",
	"amount" = 1,
	"type" = 3,
	"rarity" = 1,
	"price" = 0}
]

@export var shopItems: Array[Dictionary] = [
	{"name" = "Rod2",
	"ref" = "res://assets/items/PlaceholderRod2.png",
	"type" = 1,
	"rarity" = 1,
	"price" = 50,
	"buyprice" = 60},
	{"name" = "Rod3",
	"ref" = "res://assets/items/PlaceholderRod3.png",
	"type" = 1,
	"rarity" = 2,
	"price" = 100,
	"buyprice" = 130},
	{"name" = "Hook2",
	"ref" = "res://assets/items/PlaceholderHook2.png",
	"type" = 2,
	"rarity" = 1,
	"price" = 20,
	"buyprice" = 25},
	{"name" = "Hook3",
	"ref" = "res://assets/items/PlaceholderHook3.png",
	"type" = 2,
	"rarity" = 2,
	"price" = 40,
	"buyprice" = 50},
	{"name" = "Fish",
	"ref" = "res://assets/items/PlaceholderBait2.png",
	"type" = 3,
	"rarity" = 1,
	"price" = 10,
	"buyprice" = 12},
	{"name" = "Bait3",
	"ref" = "res://assets/items/PlaceholderBait3.png",
	"type" = 3,
	"rarity" = 2,
	"price" = 20,
	"buyprice" = 26},
]

@export var fish: Array[Array] = [
	[
		{"name" = "Fish",
		"ref" = "res://assets/items/PlaceholderFish.png",
		"rarity" = 1,
		"amount" = 1,
		"type" = 4,
		"price" = 10},
	]
]

@export var end = "res://scenes/levels/level_beach.tscn"

@export var quests: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Inventory.inv = startInv
	var i = 0
	while i < shopItems.size():
		shopItems[i]["amount"] = 1
		i += 1
	Inventory.shopItems = shopItems
	i = 0
	Fishes.fish = fish
	i = 0
	while i < quests:
		Quests.quests.append(false)
		i += 1

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	get_tree().change_scene_to_file(end)
