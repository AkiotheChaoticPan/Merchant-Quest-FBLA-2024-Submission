extends CharacterBody2D

var player
var d : int
var chase = false
var health = 60
var SPEED = 60

var attacking = false
var alive = true
var playerRange = false
var canMove = true

@onready var sprite = $AnimatedSprite2D

func _ready():
	add_to_group("Enemy")
	player = get_node("../../Player/Player")
	
	
func _physics_process(delta):
	
	if alive:
		$HealthBar.value = health
		
		if health <= 0:
			alive = false
			
		if chase && canMove:
			var direct = (player.position - self.position).normalized()
			velocity = direct * SPEED
			move_and_collide(velocity * delta)
			move_and_slide()
			if direct.x > 0:
				sprite.play("moveRight")
			else:
				sprite.play("moveLeft")
		else:
			sprite.play("idle")
	else:
		death()
		
func attack():
	if player.enemyCool == false:
		canMove = false
		$AttackCooldown.start()

func damage(dam):
	health -= dam
	if health <= 0:
		alive = false

func death():
	if health <= 0:
		canMove = false
		health = 0
		alive = false
		sprite.play("death")
		
		await sprite.animation_finished
		queue_free()
		
func _on_enemy_detection_body_entered(_body):
	if _body.is_in_group("Player"):
		chase = true

func _on_enemy_detection_body_exited(_body):
	if _body.is_in_group("Player"):
		chase = false

func _on_damage_cool_timeout():
	canMove = true
	chase = false
	$DamageCool.stop()

func _on_enemy_hit_area_entered(area):
	if area.has_method("damage"):
		chase = true
		d = 20
		damage(d)
		
