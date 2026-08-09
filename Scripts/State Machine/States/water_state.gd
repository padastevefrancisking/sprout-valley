extends State

@export var actor: Player
@export var sprite: AnimatedSprite2D


func _on_next_transitions() -> void:
	if !sprite.is_playing():
		transition.emit(Strings.STATE_IDLE)

func _on_enter(data: Dictionary = {}) -> void:
	_play_watering_state()

func _play_watering_state() -> void:
	match actor.direction:
		Vector2.UP:
			sprite.play(Strings.ANIM_WATER_UP)
		Vector2.LEFT:
			sprite.play(Strings.ANIM_WATER_LEFT)
		Vector2.RIGHT:
			sprite.play(Strings.ANIM_WATER_RIGHT)
		_:
			sprite.play(Strings.ANIM_WATER_DOWN)
