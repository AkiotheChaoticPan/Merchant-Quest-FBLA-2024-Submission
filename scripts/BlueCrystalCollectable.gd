extends StaticBody2D

@export var item : InvItem
var player = null

func _on_interact_area_body_entered(body):
	if body.is_in_group("Player"):
		player = body
		player_collect()
		await get_tree().create_timer(0.1).timeout
		self.queue_free()
		get_tree().change_scene_to_file("res://scenes/boss_fight.tscn")
		
func player_collect():
	player.collect(item)
