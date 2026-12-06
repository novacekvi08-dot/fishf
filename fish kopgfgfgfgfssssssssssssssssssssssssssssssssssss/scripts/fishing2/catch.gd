extends Area2D

var rd = RandomNumberGenerator.new()
var canCatch = false
@onready var fishing = get_parent()
@onready var audio = get_node("AudioStreamPlayer2D")
var areaF
var tired = 0
var health
var accel
var fish
var rod = Inventory._getRod()
var hook = Inventory._getHook()
var bait = Inventory._getBait()
var mut

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	fish = _getFish(bait)
	if fish["type"] == 4:
		mut = rd.randi_range(0, 2)
		if(mut == 0):
			fish["name"] += (" Group A")
		elif(mut == 1):
			fish["name"] += (" Group B")
		else:
			fish["name"] += (" Group C")
	health = fish["rarity"] + 2
	accel = fish["rarity"] - hook["rarity"]
	scale = Vector2(scale.x * (rod["rarity"] * 0.5), scale.y)
	if accel <= 0:
		accel = 1


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("intereact"):
		if canCatch:
			if tired == health:
				fishing.player.audio.stream = load(fishing.player.catch)
				fishing.player.audio.play()
				Inventory._getItem(fish)
				fishing.player.canWalk = true
				fishing.player.fishing = false
				fishing.queue_free()
			else:
				audio.play()
				areaF.visible = false
				areaF.speed += 5000 * accel
				tired += 1
				areaF.caught = true
				areaF._restart()
		else:
			fishing.player.canWalk = true
			fishing.queue_free()
		


func _on_area_entered(area: Area2D) -> void:
	if area.name == "FishArea":
		areaF = area.get_parent()
		canCatch = true


func _on_area_exited(area: Area2D) -> void:
	if area.name == "FishArea":
		canCatch = false

func _getFish(item: Dictionary) -> Dictionary:
	var ran
	ran = rd.randi_range(0, 9)
	if ran <= 5:
		ran = rd.randi_range(0, Fishes.fish[item["rarity"] - 1].size() - 1)
		return Fishes.fish[item["rarity"] - 1][ran].duplicate()
	elif ran > 5 and ran <= 8:
		ran = rd.randi_range(0, Fishes.fish.size()-1)
		var group = ran
		ran = rd.randi_range(0, Fishes.fish[group].size()-1)
		return Fishes.fish[group][ran].duplicate()
	else:
		ran = rd.randi_range(0, Fishes.fish[Fishes.fish.size() - 1].size() - 1)
		return Fishes.fish[Fishes.fish.size() - 1][ran].duplicate()
