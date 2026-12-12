extends Node2D

var score = 0
var canMove = false
var quesAns : int = 0
var corAns : int = 0

func _ready():
	if Input.get_action_strength("escape"):
		get_tree().quit()
