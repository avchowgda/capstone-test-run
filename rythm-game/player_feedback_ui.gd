extends VBoxContainer

@onready var indicator: Label = $Indicator
@onready var score_label: Label = $Score
@onready var main: Node2D = $"../../.."
var score : int = 0
@onready var timer: Timer = $Indicator/Timer


func _ready() -> void:
	main.hit.connect(succesful_hit)
	

func succesful_hit():
	indicator.text = "Great!"
	timer.start()
	score = score + 10
	score_label.text = "Score:" + str(score) 
	await timer.timeout
	indicator.text = ""
	
