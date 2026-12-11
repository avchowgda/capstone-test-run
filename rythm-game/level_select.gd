extends Control
@onready var top_score: Label = $"Mr Smith Score/Top Score"
@onready var top_score_2: Label = $"1000 Handz Score/Top Score2"

func _ready():
	top_score.text = str(Global.top_scores.get("Mr smith song", 0))
	top_score_2.text = str(Global.top_scores.get("1000 Handz", 0))
	print(Global.top_scores)

func _on_button_pressed(song : String) -> void:
	Global.level = song
	get_tree().change_scene_to_file("res://main.tscn")
