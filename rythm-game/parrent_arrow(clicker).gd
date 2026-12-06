extends Node2D
class_name Arrow

@export var arrow_speed : float = 1
@export var move_to_position : float = 700

var can_score:bool = true

func _ready() -> void:
	var tween = create_tween()
	tween.tween_property(self, "position", Vector2(position.x,move_to_position), arrow_speed)
