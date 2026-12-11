extends Node2D

signal hit(indicator_text : String, score: int)

@onready var area_2d: Area2D = $Detector/Area2D
@onready var arrow_generator: Node2D = $ArrowGenerator
@onready var arrow_generator_up: Node2D = $ArrowGeneratorUp
@onready var down_target: Node2D = $Detector/DownTarget
@onready var up_target: Node2D = $Detector/UpTarget
@onready var right_target: Node2D = $Detector/RightTarget
@onready var left_target: Node2D = $Detector/LeftTarget
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var indicator: Label = $CanvasLayer/MarginContainer/PlayerFeedbackUI/Indicator
@onready var background: Sprite2D = $Background
<<<<<<< HEAD
@onready var end_screen: Control = $CanvasLayer/EndScreen

@export var great_score : int =10
=======
@onready var Four: Dictionary = {
	"Down": {"Action" :"Down1", "Target": down_target},
	"Up" :{"Action" :"Up2", "Target": up_target},
	"Left": {"Action" :"Left3", "Target": left_target},
	"Right": {"Action" :"Right4", "Target": right_target}}
@export var current_score: int = 0
@export var great_score : int = 10
>>>>>>> 6ff4eb539ac4c1c8b214dc0b2c49765cc9b10694
@export var good_score : int = 5

var backgrounds: Dictionary = {
	"1000 Handz": {"texture" :preload("res://PNG/summer8/Summer8.png")},
	"Mr smith song": {"texture" :preload("res://PNG/summer7/Summer7.png")},
	"Song 3" : preload("res://PNG/summer6/Summer6.png"),
	"Song 4" : preload("res://PNG/summer5/Summer5.png"),
	"Song 5" : preload("res://PNG/summer 4/Summer4.png"),
	"Song 6" : preload("res://PNG/summer 3/Summer3.png"),
	"Song 7" : preload("res://PNG/summer 2/Summer2.png"),
	"Song 8" : preload("res://PNG/summer 1/Summer1.png")}

func _ready():
<<<<<<< HEAD
	animation_player.play("start")
	await animation_player.animation_finished
	animation_player.play(Global.level)
	await animation_player.animation_finished
	end_screen.visibility = true
	end_screen.good_score
	background.texture = backgrounds[Global.level]
=======
	animation_player.play(Global.level)
	background.texture = backgrounds[Global.level]["texture"]
>>>>>>> 6ff4eb539ac4c1c8b214dc0b2c49765cc9b10694
	indicator.text = animation_player.current_animation
	await animation_player.animation_finished
	
	if current_score > Global.top_scores.get(Global.level, 0):
		Global.top_scores[Global.level] = current_score
	
	get_tree().change_scene_to_file("res://level_select.tscn")


func _process(_delta: float) -> void:
	for x in area_2d.get_overlapping_areas():
		if x.get_parent().can_score == true:
			for direction in Four:
				if Input.is_action_pressed(Four[direction]["Action"]) and x.name.contains(direction):
					Four[direction]["Target"].animation_player.play("Hit'")
					send_to_ui(x)

func send_to_ui(area: Area2D):
	if area.name.contains("great"):
		hit.emit("Great!",great_score)
		current_score += great_score
	elif area.name.contains("good"):
		hit.emit("Good.",good_score)
		current_score += good_score
	area.get_parent().can_score = false
