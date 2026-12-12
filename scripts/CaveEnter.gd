extends CharacterBody2D


func _on_area_2d_body_entered(_body):
	get_tree().change_scene_to_file("res://scenes/cave_one.tscn")
