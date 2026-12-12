extends Control

var music = AudioServer.get_bus_index("Music")
var sfx = AudioServer.get_bus_index("SFX")

func _on_sfx_value_changed(value):
	AudioServer.set_bus_volume_db(sfx, value)

	if value == -30:
		AudioServer.set_bus_mute(sfx, true)
	else:
		AudioServer.set_bus_mute(sfx, false)


func _on_music_value_changed(value):
	AudioServer.set_bus_volume_db(music, value)

	if value == -30:
		AudioServer.set_bus_mute(music, true)
	else:
		AudioServer.set_bus_mute(music, false)


func _on_back_pressed():
	get_tree().change_scene_to_file("res://scenes/menu.tscn")
