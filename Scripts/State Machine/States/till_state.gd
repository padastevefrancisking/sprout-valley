extends State

@export var actor: Player
@export var sprite: AnimatedSprite2D


func _on_next_transitions() -> void:
	if !sprite.is_playing():
		transition.emit(Strings.STATE_IDLE)

func _on_enter(data: Dictionary = {}) -> void:
	_play_tilling_animation()
	
func _on_exit() -> void:
	pass

func _play_tilling_animation() -> void:
	match actor.direction:
		Vector2.UP:
			sprite.play(Strings.ANIM_HOE_UP)
		Vector2.LEFT:
			sprite.play(Strings.ANIM_HOE_LEFT)
		Vector2.RIGHT:
			sprite.play(Strings.ANIM_HOE_RIGHT)
		_:
			sprite.play(Strings.ANIM_HOE_DOWN)
