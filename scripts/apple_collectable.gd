extends StaticBody2D


func _ready():
	falling()
	
func falling():
	$AnimationPlayer.play("falling")
	await get_tree().create_timer(1.5).timeout
	$AnimationPlayer.play("fading")
	await get_tree().create_timer(0.3).timeout
	queue_free()
