extends Control

func _ready():
	$Panel/Title.play("default")
	$ColorRect.visible = false

func _on_play_pressed():
	$ColorRect.visible = true
	$ColorRect/transition.play("fade_in")
	await get_tree().create_timer(1.0).timeout
	get_tree().change_scene_to_file("res://scenes/opening.tscn")

func _on_quit_pressed():
	get_tree().quit()
