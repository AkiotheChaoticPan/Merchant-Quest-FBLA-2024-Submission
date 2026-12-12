extends Node2D

func _ready():
	$Camera2D.make_current()
	$AnimatedSprite2D.play("bossDead")
	await $AnimatedSprite2D.animation_finished
	$AnimatedSprite2D.play("default")
	await $AnimatedSprite2D.animation_finished
	await get_tree().create_timer(2).timeout
	$NinePatchRect.visible = true
	$NinePatchRect/Text.text = "Congratulations on beating the Game! You have estored the peace and Light of FBLA to the world! Final Score: " + str(World.score)
	$NinePatchRect/Text2.text = "Out of all of the questions, you answered " + str(World.corAns) + " out of " + str(World.quesAns) + "!"
	
