extends Area2D

@onready var fishingFish = get_parent()
@onready var fishing = fishingFish.get_parent()
var first = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_bar_area_entered(area: Area2D) -> void:
	if area.name == self.name:
		fishingFish.visible = true
		fishingFish.caught = false


func _on_bar_area_exited(area: Area2D) -> void:
	if fishingFish.caught:
		fishingFish.visible = false
	else:
		fishing.player.canWalk = true
		fishing.queue_free()
