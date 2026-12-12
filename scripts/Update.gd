extends Label


func _on_quizzler_bad():
	self.visible = true
	self.text = "Wrong answer, 25 points from final score, decreased damage!"
	await get_tree().create_timer(2).timeout
	self.visible = false

func _on_quizzler_good():
	self.visible = true
	self.text = "With your knowledge, your damage has been Amplified! Your score increased!"
	await get_tree().create_timer(2).timeout
	self.visible = false
