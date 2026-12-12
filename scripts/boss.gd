extends CharacterBody2D


var health = 350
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
	add_to_group("Boss")
	$AnimatedSprite2D.play("idle")
		
func _physics_process(_delta):
	if alive:
		$HealthBar.value = health
		
		if health <= 0:
			alive = false

func shoot_player():
	
	var numF = 30  
	var cir = 50   
	
	for i in range(100):
		$AnimatedSprite2D.play("attack")
		for j in range(numF):
			var angle = j * (360 / numF)  
			var newFire = fire.instantiate()
			newFire.rotation = angle  
			newFire.global_position = $Marker2D.global_position + Vector2(cos(deg_to_rad(angle)), sin(deg_to_rad(angle))) * cir
			angle += 20.25 
			add_child(newFire)
			
		await get_tree().create_timer(1.5).timeout
		$AnimatedSprite2D.play("angry")
		await get_tree().create_timer(3).timeout
	
	
func damage(dam):
	health -= dam
	
	if health <= 0:
		alive = false
		
		get_tree().change_scene_to_file("res://scenes/the_end.tscn")
		

func _on_hit_box_area_entered(area):
	if area.has_method("damage"):
		d = 50
		damage(d)


func _on_dialogue_dialogue_finished():
	World.canMove = true
	await get_tree().create_timer(3).timeout
	shoot_player()
