extends Control

@onready var good_container: HBoxContainer = $PanelContainer/MarginContainer/VBoxContainer/GoodContainer
@onready var good_score: Label = $PanelContainer/MarginContainer/VBoxContainer/GoodContainer/GoodScore
@onready var total_score: Label = $PanelContainer/MarginContainer/VBoxContainer/TotalScore
@onready var great_score: Label = $PanelContainer/MarginContainer/VBoxContainer/GreatContainer/GreatScore


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://level_select.tscn")
