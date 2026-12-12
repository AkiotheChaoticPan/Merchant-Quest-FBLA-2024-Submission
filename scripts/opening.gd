extends Control

signal dialogue_finished

@export_file("*.json") var d_file

var dia = []
var currDiaID = 0
var actDia = false
var fin = false

func _ready():
	$AnimatedSprite2D.play("default")
	$Camera2D.enabled = true
	$Camera2D.make_current()
	self.start()

func start():
	if actDia:
		return
	actDia = true
	dia = load_dialogue()
	currDiaID = -1
	next_script()
	
func load_dialogue():
	var file = FileAccess.open("res://dialogue/opening.json", FileAccess.READ)
	var content = JSON.parse_string(file.get_as_text())
	return content
	
func _input(event):
	if !actDia:
		return
	if event.is_action_pressed("interact"):
		next_script()
	
func next_script():
	currDiaID += 1
	if currDiaID >= len(dia):
		actDia = false
		$NinePatchRect.visible = false
		emit_signal("dialogue_finished")
		$Camera2D.enabled = false
		get_tree().change_scene_to_file("res://scenes/world.tscn")
		return 
		
	
	$NinePatchRect/RichTextLabel.text = dia[currDiaID]['text']
