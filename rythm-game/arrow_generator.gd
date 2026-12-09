extends Node

@export var scene_to_instance : PackedScene

func make_arrow() -> void:
	add_child(scene_to_instance.instantiate())
