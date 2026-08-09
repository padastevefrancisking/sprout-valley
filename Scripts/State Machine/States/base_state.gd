@abstract
extends Node
class_name State

@warning_ignore("unused_signal")
signal transition(state_name: String, data: Dictionary)


func _on_process(_delta: float) -> void:
	pass

func _on_physics_process(_delta: float) -> void:
	pass

func _on_next_transitions() -> void:
	pass

func _on_enter(data: Dictionary = {}) -> void:
	pass
	
func _on_exit() -> void:
	pass
