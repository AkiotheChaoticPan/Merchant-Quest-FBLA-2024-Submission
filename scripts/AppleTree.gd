extends Node2D

var state = "no apples"
var playerRange = false
var apple = preload("res://scenes/apple_collectable.tscn")
var player = null

@export var item : InvItem

func _ready():
	if state == "no apples":
		$Growth.start()
		
func _process(_delta):
	if state == "no apples":
		$AnimatedSprite2D.play("no_apples")
	if state == "apples":
		$AnimatedSprite2D.play("apples")
		if playerRange:
			if Input.is_action_just_released("interact"):
				state = "no apples"
				drop_apple()
				
func drop_apple():
	var appleIns = apple.instantiate()
	
	appleIns.global_position = $Marker2D.global_position
	get_parent().add_child(appleIns)
	
	player.collect(item)
	
	await get_tree().create_timer(3).timeout
	$Growth.start()

func _on_pickable_area_body_entered(body):
	if body.is_in_group("Player"):
		playerRange = true
		player = body

func _on_pickable_area_body_exited(body):
	if body.is_in_group("Player"):
		playerRange = false

func _on_growth_timeout():
	if state == "no apples":
		state = "apples"
