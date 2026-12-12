extends Area2D

var speed = 90

func _ready():
	$AnimatedSprite2D.play("default")
	set_as_top_level(true)
	add_to_group("Magic")

func _process(delta):
	position += (Vector2.RIGHT * speed).rotated(rotation) * delta
	
func _on_visible_on_screen_enabler_2d_screen_exited():
	queue_free()

func _on_body_entered(body):
	if body.is_in_group("Player"):
		body.damage()
	if body.is_in_group("Magic"):
		pass
	if body.is_in_group("Boss"):
		pass
	else: 
		queue_free()
