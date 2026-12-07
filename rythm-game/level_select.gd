extends Control


func _process(delta: float) -> void:
	pass


func _on_button_pressed(song : String) -> void:
	Global.level = song
	get_tree().change_scene_to_file("res://main.tscn")
