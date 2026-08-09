# Player Idle State
extends State

@export var actor: Player
@export var sprite: AnimatedSprite2D


func _on_physics_process(_delta: float) -> void:
	match actor.direction:
		Vector2.LEFT:
			sprite.play(Strings.ANIM_IDLE_LEFT)
		Vector2.RIGHT:
			sprite.play(Strings.ANIM_IDLE_RIGHT)
		Vector2.UP:
			sprite.play(Strings.ANIM_IDLE_UP)
		_:
			sprite.play(Strings.ANIM_IDLE_DOWN)

func _on_next_transitions() -> void:
	GameInputEvents.movement_input()

	if GameInputEvents.is_movement_input():
		transition.emit(Strings.STATE_WALK)
	
	if actor.current_tool == DataTypes.Tools.AxeWood and GameInputEvents.use_tool():
		transition.emit(Strings.STATE_AXE)
	elif actor.current_tool == DataTypes.Tools.TillGround and GameInputEvents.use_tool():
		transition.emit(Strings.STATE_TILL)
	elif actor.current_tool == DataTypes.Tools.WaterCrops and GameInputEvents.use_tool():
		transition.emit(Strings.STATE_WATER)
