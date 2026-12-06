extends Control


@onready var timer = get_node("Timer")
@onready var label = get_node("Label")
@onready var player = get_parent().get_parent()
@onready var face = get_node("Face")
@onready var audio = get_node("AudioStreamPlayer2D")

var dialogue: Array[String]
var faces: Array[String]
var dialogueNum
var voices: Array[String]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	z_index = 4096
	dialogueNum = 0
	label.text = dialogue[dialogueNum]
	face.texture = load(faces[dialogueNum])
	audio.stream = load(voices[dialogueNum])
	audio.play()
	timer.timeout.connect(_showText)
	_showText()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("intereact") and label.visible_ratio == 1:
		label.visible_ratio = 0
		_showText()
		if dialogueNum < dialogue.size():
			label.text = dialogue[dialogueNum]
			face.texture = load(faces[dialogueNum])
			audio.stream = load(voices[dialogueNum])
			audio.play()
	if Input.is_action_just_pressed("skip"):
		timer.stop()
		label.visible_ratio = 1
		dialogueNum += 1


func _showText() -> void:
	if dialogueNum >= dialogue.size():
		queue_free()
		if player != null:
			player.canWalk = true
		return
		
	
	label.visible_characters += 1
	
	if label.visible_ratio == 1:
		dialogueNum += 1
	else:
		timer.start()
