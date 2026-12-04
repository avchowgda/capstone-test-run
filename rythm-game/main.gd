extends Node2D

var Down: bool = false
var Up: bool = false
var Left: bool = false
var Right: bool = false

@onready var area_2d: Area2D = $Detector/Area2D
@onready var arrow_generator: Node2D = $dddddArrowGenerator
@onready var arrow_generator_up: Node2D = $ArrowGeneratorUp
@onready var down_target: Node2D = $Detector/DownTarget
@onready var up_target: Node2D = $Detector/UpTarget
@onready var right_target: Node2D = $Detector/RightTarget
@onready var left_target: Node2D = $Detector/LeftTarget
<<<<<<< Updated upstream
=======
<<<<<<< HEAD
signal hit
=======
>>>>>>> Stashed changes

>>>>>>> 27bf8e66599d98fac16b7f6668ee8a3becf63af2

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Down1"):
		Down= true
	else:
		Down = false
	if event.is_action_pressed("Up2"):
		Up= true
	else:
		Up = false
	if event.is_action_pressed("Left3"):
		Left= true
	else:
		Left = false
	if event.is_action_pressed("Right4"):
		Right= true
	else:
		Right = false
	if event.is_action_pressed("ui_test_up"):
		arrow_generator_up.make_arrow()
	if event.is_action_pressed("ui_test_down"):
		arrow_generator.make_arrow()

func _process(_delta: float) -> void:
	for x in area_2d.get_overlapping_areas():
<<<<<<< Updated upstream
		if Down == true and x.name == "Down":
			down_target.animation_player.play("Hit'")
		if Up == true and x.name == "Up":
			up_target.animation_player.play("Hit'")
=======
<<<<<<< HEAD
		if Down == true and x.name.contains("Down"):
			down_target.animation_player.play("Hit'")
			hit.emit()
		if Up == true and x.name == "Up":
			up_target.animation_player.play("Hit'")
			hit.emit()
		if Left == true and x.name.contains("Left"):
			left_target.animation_player.play("Hit'")
			hit.emit()
		if Right == true and x.name.contains("Up"):
			right_target.animation_player.play("Hit'")
			hit.emit()
=======
		if Down == true and x.name == "Down":
			down_target.animation_player.play("Hit'")
		if Up == true and x.name == "Up":
			up_target.animation_player.play("Hit'")
>>>>>>> Stashed changes
		if Left == true and x.name == "Left":
			left_target.animation_player.play("Hit'")
		if Right == true and x.name == "Right":
			right_target.animation_player.play("Hit'")
<<<<<<< Updated upstream
=======
>>>>>>> 27bf8e66599d98fac16b7f6668ee8a3becf63af2
>>>>>>> Stashed changes
