extends Node



var inv

var shopItems

var boosts = [
	{"name" = "Group A Boost", "boost" = 0, "level" = 0, "ref" = "res://assets/items/PlaceHolderA.png", "amount" = 0, "next" = 5},
	{"name" = "Group B Boost", "boost" = 0, "level" = 0, "ref" = "res://assets/items/PlaceHolderB.png", "amount" = 0, "next" = 5},
	{"name" = "Group C Boost", "boost" = 0, "level" = 0, "ref" = "res://assets/items/PlaceHolderC.png", "amount" = 0, "next" = 5}]

var aNum = 0
var bNum = 0
var cNum = 0

var aNext = 5
var bNext = 5
var cNext = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _getItem(item: Dictionary) -> void:
	var i = 0
	while i < inv.size():
		if inv[i]["name"] == item["name"]:
			inv[i]["amount"] += item["amount"]
			return
		i += 1
	inv.append(item.duplicate())
	inv.sort_custom(_sortInv)



func _loseItem(item: Dictionary) -> void:
	var i = 0
	while i < inv.size():
		if inv[i]["name"] == item["name"]:
			if inv[i]["amount"] > item["amount"]:
				inv[i]["amount"] -= item["amount"]
				break
			elif inv[i]["amount"] == item["amount"]:
				inv.remove_at(i)
				inv.sort_custom(_sortInv)
		i += 1

func _sortInv(a, b):
	if(a["type"] == b["type"]):
		if(a["rarity"] == b["rarity"]):
			return false
		else:
			return a["rarity"] < b["rarity"]
	else:
		return a["type"] < b["type"]

func _getRod() -> Dictionary:
	var i = 0
	var rod = {"rarity" = -1}
	while i < inv.size():
		if inv[i]["type"] == 1 and inv[i]["rarity"] > rod["rarity"]:
			rod = inv[i]
		elif inv[i]["type"] > 1:
			return rod
		i += 1
	return rod

func _getHook() -> Dictionary:
	var i = 0
	var hook = {"rarity" = -1}
	while i < inv.size():
		if inv[i]["type"] == 2 and inv[i]["rarity"] > hook["rarity"]:
			hook = inv[i]
		elif inv[i]["type"] > 2:
			return hook
		i += 1
	return hook
	
func _getBait() -> Dictionary:
	var i = 0
	var bait = {"rarity" = -1}
	while i < inv.size():
		if inv[i]["type"] == 3 and inv[i]["rarity"] > bait["rarity"]:
			bait = inv[i]
		elif inv[i]["type"] > 3:
			return bait
		i += 1
	return bait

func _hasItem(item: String) -> bool:
	var i = 0
	while i < inv.size():
		if inv[i]["name"] == item:
			return true
		i += 1
	return false
	
func _getType(item: Dictionary) -> String:
	match item["type"]:
		0:
			return "Currency"
		1:
			return "Rod"
		2:
			return "Hook"
		3:
			return "Bait"
		4:
			return "Fish"
		5:
			return "Quest Item"
	return "G"

func _getRarity(item: Dictionary) -> String:
	match item["rarity"]:
		0:
			return "Special"
		1:
			return "Common"
		2:
			return "Unommon"
		3:
			return "Rare"
		4:
			return "Legendary"
	return "G"
