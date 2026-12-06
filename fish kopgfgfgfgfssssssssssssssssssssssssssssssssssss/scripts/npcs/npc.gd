extends StaticBody2D

@export var dialogue: Array[String]
@export var afterDialogue: Array[String]
@onready var dialogueBox = preload("res://scenes/dialogue/dialogue_box.tscn")
var dia
@onready var player = get_node("../Player")
@onready var cam = player.get_node("Camera2D")
@onready var sprite = get_node("Sprite2D")
@export var faces: Array[String]
@export var afterFaces: Array[String]
var talked = false
@export var talkedQuest: int
@export var defaultSprite: String
@export var voices: Array[String]
@export var afterVoices: Array[String]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sprite.texture = load(defaultSprite)



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _do():
	dia = dialogueBox.instantiate()
	if !talked:
		dia.dialogue = dialogue
		dia.faces = faces
		dia.voices = voices
		talked = true
	else:
		dia.dialogue = afterDialogue
		dia.faces = afterFaces
		dia.voices = afterVoices
	cam.add_child(dia)
	player.canWalk = false
