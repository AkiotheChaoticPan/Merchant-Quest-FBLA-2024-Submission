extends Area2D

var speed = 400

func _ready():
	$AnimatedSprite2D.play("default")
	set_as_top_level(true)

func _process(delta):
	position += (Vector2.RIGHT * speed).rotated(rotation) * delta
	
func damage():
	pass	
	
func _on_visible_on_screen_enabler_2d_screen_exited():
	queue_free()

func _on_body_entered(body):
	if body.is_in_group("Boss") || body.is_in_group("Enemy"):
		body.damage(body.d)
	if body.is_in_group("Player"):
		pass
	else: 
		queue_free()
