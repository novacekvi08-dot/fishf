extends Node

var savePath: String = "user://FishSave.json"
var data: Dictionary = {
	"test": false,
	"inventory": 0,
	"quests": 0,
	"boosts": 0
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _load() -> void:
	if FileAccess.file_exists(savePath):
		var file = FileAccess.open(savePath, FileAccess.READ)
		var fileData = file.get_var()
		for i in fileData:
			if data.has(i):
				data[i] = fileData[i]
		file.close()
	
func _save() -> void:
	data.test = true
	var file = FileAccess.open(savePath, FileAccess.WRITE)
	file.store_var(data)
	file.close()
