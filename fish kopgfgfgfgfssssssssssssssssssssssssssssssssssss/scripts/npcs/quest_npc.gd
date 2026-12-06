extends StaticBody2D

@export var questNums: Array[int]
@export var items: Array[Dictionary]
@export var completeQuest: int
@export var dialogue: Array[String]
@export var faces: Array[String]
@export var voices: Array[String]
@export var afterDialogue: Array[String]
@export var afterFaces: Array[String]
@export var afterVoices: Array[String]
@export var questDialogue: Array[Array]
@export var questFaces: Array[Array]
@export var questVoices: Array[Array]
@export var completeDialogue: Array[String]
@export var completeFaces: Array[String]
@export var completeVoices: Array[String]
@export var afterCompleteDialogue: Array[String]
@export var afterCompleteFaces: Array[String]
@export var afterCompleteVoices: Array[String]
@export var talkedQuest: int
@export var sprites: Array[String]
@export var defaultSprite: String
@export var completeSprite: String
@export var reward: Dictionary
@onready var dialogueBox = preload("res://scenes/dialogue/dialogue_box.tscn")
var dia
@onready var player = get_node("../Player")
@onready var cam = player.get_node("Camera2D")
var completed = true
var questDone = false
@onready var sprite = get_node("Sprite2D")
var currentQuestD: Array[String]
var currentQuestF: Array[String]
var currentQuestV: Array[String]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var i = 0
	completed = false
	if Quests.quests[completeQuest] == true:
		sprite.texture = load(completeSprite)
	else:
		while i < questNums.size() and !completed:
			if Quests.quests[questNums[i]] == true:
				sprite.texture = load(sprites[i])
				completed = true
			i += 1
		if !completed:
			sprite.texture = load(defaultSprite)
			


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _do():
	dia = dialogueBox.instantiate()
	if !Quests.quests[talkedQuest]:
		dia.dialogue = dialogue
		dia.faces = faces
		dia.voices = voices
		Quests.quests[talkedQuest] = true
	else:
		completed = true
		questDone = false
		var i = 0
		while i < items.size():
			if !Quests.quests[questNums[i]]:
				if Inventory._hasItem(items[i]["name"]):
					Inventory._loseItem(items[i])
					Quests.quests[questNums[i]] = true
					currentQuestD.assign(questDialogue[i])
					currentQuestF.assign(questFaces[i])
					currentQuestV.assign(questVoices[i])
					dia.dialogue = currentQuestD
					dia.faces = currentQuestF
					dia.voices = currentQuestV
					sprite.texture = load(sprites[i])
					questDone = true
				else:
					completed = false
			i += 1
		if completed:
			if Quests.quests[completeQuest] == true:
				dia.dialogue = afterCompleteDialogue
				dia.faces = afterCompleteFaces
				dia.voices = afterCompleteVoices
			else:
				Inventory._getItem(reward)
				dia.dialogue = completeDialogue
				dia.faces = completeFaces
				dia.voices = completeVoices
				sprite.texture = load(completeSprite)
				Quests.quests[completeQuest] = true
		elif !questDone:
			dia.dialogue = afterDialogue
			dia.faces = afterFaces
			dia.voices = afterVoices
	cam.add_child(dia)
	player.canWalk = false
