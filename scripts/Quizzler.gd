extends CharacterBody2D


var health = 300
var d = 50
var alive = true
var playerRange = false
var player
var first = true

const fire = preload("res://scenes/fireball.tscn")

signal good
signal bad
signal no
signal yes

func _ready():
	$QuizzlerCamera.enabled = false
	$AnimatedSprite2D.play("idle")
		
func _physics_process(_delta):
	if alive:
		$HealthBar.value = health
		
		if health <= 0:
			alive = false

func shoot_player():
	$AnimatedSprite2D.play("attack")
	var numF = 30  
	var cir = 50   
	
	for i in range(4):
		for j in range(numF):
			var angle = j * (360 / numF)  
			var newFire = fire.instantiate()
			newFire.rotation = angle  
			newFire.global_position = $Marker2D.global_position + Vector2(cos(deg_to_rad(angle)), sin(deg_to_rad(angle))) * cir
			angle += 15.25 
			add_child(newFire)
			
		await get_tree().create_timer(2).timeout
	await get_tree().create_timer(5).timeout
	World.canMove = false
	$QuizzlerCamera/Quiz.visible = true
	emit_signal("no")
	d = 50
	
func damage(dam):
	health -= dam
	self.position.x = randi_range(804, 1095)
	self.position.y = randi_range(-600, -890)
	if health <= 0:
		alive = false
		get_tree().change_scene_to_file("res://scenes/quizzler_death.tscn")
		
func _on_detection_range_body_entered(body):
	if body.is_in_group("Player"):
		playerRange = true
		player = body
		
		$QuizzlerCamera.enabled = true
		$QuizzlerCamera.make_current()
		if first == true:
			World.canMove = false
			$QuizzlerCamera/Dialogue.start()
			first = false

func _on_detection_range_body_exited(body):
	if body.is_in_group("Player"):
		playerRange = false
		World.canMove = true
		$QuizzlerCamera.enabled = false
		
func _on_dialogue_dialogue_finished():
	emit_signal("no")
	$QuizzlerCamera/Quiz.visible = true

func _on_quiz_fin():
	shoot_player()
	emit_signal("yes")
	d = 50
	
func _on_hit_box_area_entered(area):
	if area.has_method("damage"):
		d = 50
		damage(d)

func _on_quiz_cor():
	d += 50
	emit_signal("good")

func _on_quiz_inc():
	d -= 25
	emit_signal("bad")
