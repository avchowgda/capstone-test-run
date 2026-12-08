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

@export var great_score : int =10
@export var good_score : int = 5

var backgrounds: Dictionary = {
	"1000 Handz": preload("res://PNG/summer8/Summer8.png"),
	"Mr smith song": preload("res://PNG/summer7/Summer7.png"),
	"Song 3" : preload("res://PNG/summer6/Summer6.png"),
	"Song 4" : preload("res://PNG/summer5/Summer5.png"),
	"Song 5" : preload("res://PNG/summer 4/Summer4.png"),
	"Song 6" : preload("res://PNG/summer 3/Summer3.png"),
	"Song 7" : preload("res://PNG/summer 2/Summer2.png"),
	"Song 8" : preload("res://PNG/summer 1/Summer1.png"),
}

func _ready():
	animation_player.play(Global.level)
	background.texture = backgrounds[Global.level]
	indicator.text = animation_player.current_animation

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_test_up"):
		arrow_generator_up.make_arrow()
	if event.is_action_pressed("ui_test_down"):
		arrow_generator.make_arrow()

func _process(_delta: float) -> void:
	for x in area_2d.get_overlapping_areas():
		if x.get_parent().can_score == true:
			if Input.is_action_pressed("Down1") and x.name.contains("Down"):
				down_target.animation_player.play("Hit'")
				send_to_ui(x)
			if Input.is_action_pressed("Up2") and x.name.contains("Up"):
				up_target.animation_player.play("Hit'")
				send_to_ui(x)
			if Input.is_action_pressed("Left3") and x.name.contains("Left"):
				left_target.animation_player.play("Hit'")
				send_to_ui(x)
			if Input.is_action_pressed("Right4") and x.name.contains("Right"):
				right_target.animation_player.play("Hit'")
				send_to_ui(x)

func send_to_ui(area: Area2D):
	if area.name.contains("great"):
		hit.emit("Great!",great_score)
	elif area.name.contains("good"):
		hit.emit("Good.",good_score)
	area.get_parent().can_score = false
