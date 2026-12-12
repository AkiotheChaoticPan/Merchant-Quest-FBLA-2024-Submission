extends Control


func _ready():
	$QuizDeath.start()
	$AnimatedSprite2D.play("default")

func _on_quiz_death_dialogue_finished():
	$ColorRect.visible = true
	await get_tree().create_timer(2).timeout
	$ColorRect.visible = false
	$AnimatedSprite2D.play("give")
	await get_tree().create_timer(3).timeout
	get_tree().change_scene_to_file("res://scenes/cave_two.tscn")
