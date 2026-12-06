extends Area2D

var rd = RandomNumberGenerator.new()
var startpos
var canCatch = false
@onready var fishing = get_parent()
var areaF

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	startpos = rd.randi_range(-150, 150)
	position.x = startpos


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("intereact") and areaF.tireMode == false:
		if canCatch:
			areaF.tireMode = true
			areaF.timer.timeout.connect(areaF._changeDir)
			areaF.timer.start()
			queue_free()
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
