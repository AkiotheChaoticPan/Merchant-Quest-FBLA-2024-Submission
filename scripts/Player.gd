extends CharacterBody2D

# speed is auto 100
@export var moveSpeed : float = 100
@export var health = 120
@export var inv : Inv

@onready var sprite : AnimatedSprite2D = $AnimatedSprite2D
@onready var camera = $Camera2D 
@onready var enemy = get_node("../../Enemies/GreenSlime")


# camera limits
var minBounds = Vector2(-1425, -979)
var maxBounds = Vector2(1365, 901)
var facingDirection := Vector2(1, 0)  # initial facing direction is down

# combat system

var alive = true
var enemyRange = false
var enemyCool = true
var magic = preload("res://scenes/slash.tscn")
var attacking = false
var mag = false

func _ready():
	World.canMove = true
	alive = true
	$UI/InvUI.visible = false
	sprite.play("idleDown")
	add_to_group("Player")

func _physics_process(delta):
	if Input.get_action_strength("escape"):
		get_tree().quit()
	if World.canMove:
		var inputDir = Vector2(
			Input.get_action_strength("walkRight") - Input.get_action_strength("walkLeft"),
			Input.get_action_strength("walkDown") - Input.get_action_strength("walkUp")
		)
		velocity = inputDir * moveSpeed	
		
		if inputDir.x != 0 or inputDir.y != 0:
			$Marker2D.global_rotation = facingDirection.angle()
			facingDirection = inputDir.normalized()  # Update facing direction
		move_and_collide(velocity * delta)
		move_and_slide()
		update_animation(inputDir)
		if alive:
			restrict_movement()
			attack()
			damage()
		else:
			death()

func restrict_movement():
	# Restrict player's movement within bounds
	position = global_position
	position.x = clamp(position.x, minBounds.x, maxBounds.x)
	position.y = clamp(position.y, minBounds.y, maxBounds.y)
	global_position = position

func update_animation(inputDir: Vector2):
	if inputDir.x == 0 and inputDir.y == 0:
		# No movement, play idle animation based on the last direction faced
		match sprite.animation:
			"moveUp":
				sprite.play("idleUp")
			"moveDown":
				sprite.play("idleDown")
			"moveLeft":
				sprite.play("idleLeft")
			"moveRight":
				sprite.play("idleRight")
	else:
		# Play walk animation based on the current direction
		if abs(inputDir.x) > abs(inputDir.y):
			# Horizontal movement
			if inputDir.x > 0:
				sprite.play("moveRight")
			else:
				sprite.play("moveLeft")
		else:
			# Vertical movement
			if inputDir.y < 0:
				sprite.play("moveUp")
			else:
				sprite.play("moveDown")

# player inventory
func collect(item):
	$UI/InvUI.visible = true
	inv.insert(item)
	await get_tree().create_timer(7).timeout
	$UI/InvUI.visible = false

# combat handling system

func damage():
	$UI/HealthBar.value = health
	if enemyRange && enemyCool:
		health -= 10
		enemyCool = false
		# print("Player Health: " + str(health))
		World.canMove = false
		$AttackCooldown.start()
		if health <= 0:
			alive = false
		
func attack():
	if Input.is_action_just_pressed("attack") && !attacking:
		attacking = true
		var magicIns = magic.instantiate()
			
		magicIns.rotation = $Marker2D.rotation
		magicIns.global_position = $Marker2D.global_position
		add_child(magicIns)
		
		$DealAttack.start()
		# determine the attack direction based on the facing direction
		if facingDirection.x > 0:
			sprite.play("attackRight")
			$Slash.play()
			await get_tree().create_timer(2).timeout
		else:
			sprite.play("attackLeft")
			$Slash.play()
			await get_tree().create_timer(2).timeout
			
func death():
	if health <= 0:
		health = 0
		alive = false
		sprite.play("dead")
		await sprite.animation_finished
		get_tree().change_scene_to_file("res://scenes/game_over.tscn")
		

func _on_player_detection_body_entered(body):
	if body.is_in_group("Enemy"):
		enemyRange = true
	if body.is_in_group("Magic"):
		mag = true

func _on_player_detection_body_exited(body):
	if body.is_in_group("Enemy"):
		enemyRange = false
		
func _on_attack_cooldown_timeout():
	enemyCool = true
	World.canMove = true
	$AttackCooldown.stop()

func _on_deal_attack_timeout():
	$DealAttack.stop()
	attacking = false

func _on_interact_range_area_entered(area):
	if area.is_in_group("Magic"):
		health -= 15
		if health <= 0:
			health = 0
			World.canMove = false
			death()
		# print("ow")

func _on_quizzler_no():
	self.visible = false

func _on_quizzler_yes():
	self.visible = true
