extends Node2D

func _ready():
	$Dialogue.start()

func _on_area_2d_area_entered(area):
	World.canMove = false

func _on_dialogue_dialogue_finished():
	$Area2D.queue_free()
