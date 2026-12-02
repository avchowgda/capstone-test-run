extends Area2D


func _on_area_entered(area: Area2D) -> void:
	var to_delete = area.get_parent()
	to_delete.queue_free()
	
