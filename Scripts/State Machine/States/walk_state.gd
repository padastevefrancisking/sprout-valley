# Player Walk State
extends State

@export var actor: Player
@export var sprite: AnimatedSprite2D
@export var speed: float = 100

var faced_direction: Vector2
var primary_direction: Vector2 = Vector2.DOWN
var has_primary: bool = false

var direction_queue: Array[Vector2] = []
var target_coordinate: Vector2
var tween: Tween

var _movement: Vector2
var magnitude_threshold: float = 0.5

func _on_physics_process(_delta: float) -> void:
	_movement = GameInputEvents.movement_input()
	
	# Stays here
	if _movement != Vector2.ZERO:
		_determine_direction()
	# Place on Movement Component
	_apply_physics()
	# Place on Animation Component
	_play_walk_animation()

func _on_next_transitions() -> void:
	if not GameInputEvents.is_movement_input():
		transition.emit(Strings.STATE_IDLE)
	
	if actor.current_tool == DataTypes.Tools.AxeWood and GameInputEvents.use_tool():
		transition.emit(Strings.STATE_AXE)
	elif actor.current_tool == DataTypes.Tools.TillGround and GameInputEvents.use_tool():
		transition.emit(Strings.STATE_TILL)
	elif actor.current_tool == DataTypes.Tools.WaterCrops and GameInputEvents.use_tool():
		transition.emit(Strings.STATE_WATER)

func _on_enter() -> void:
	direction_queue.clear()
	target_coordinate = Vector2.ZERO

func _on_exit() -> void:
	has_primary = false

#region Helper Functions
func _determine_direction() -> void:
	if not has_primary:
		if _movement.x != 0:
			primary_direction = Vector2(sign(_movement.x), 0)
		else:
			primary_direction = Vector2(0, sign(_movement.y))
			
		has_primary = true
		
	else:
		if _movement.x != 0  and _movement.y == 0:
			primary_direction = Vector2(sign(_movement.x), 0)
		elif _movement.x == 0 and _movement.y != 0:
			primary_direction = Vector2(0, sign(_movement.y))
			
	if primary_direction.x != 0 and _movement.y != 0:
		faced_direction = Vector2(0, sign(_movement.y))
	elif primary_direction.y != 0 and _movement.x != 0:
		faced_direction = Vector2(sign(_movement.x), 0)
	else:
		faced_direction = primary_direction
	
	actor.direction = faced_direction

func _apply_physics() -> void:
	if not target_coordinate == Vector2.ZERO:
		return
	
	target_coordinate = actor.position
	match actor.direction:
		Vector2.UP:
			target_coordinate += Vector2.UP * Numbers.PIXEL_SIZE
		Vector2.DOWN:
			target_coordinate += Vector2.DOWN * Numbers.PIXEL_SIZE
		Vector2.LEFT:
			target_coordinate += Vector2.LEFT * Numbers.PIXEL_SIZE
		Vector2.RIGHT:
			target_coordinate += Vector2.RIGHT * Numbers.PIXEL_SIZE
		_:
			pass
	
	_move_player(target_coordinate)
	
func _play_walk_animation() -> void:
	var direction = (target_coordinate - actor.position).normalized()
	match direction:
		Vector2.UP:
			sprite.play(Strings.ANIM_WALK_UP)
		Vector2.LEFT:
			sprite.play(Strings.ANIM_WALK_LEFT)
		Vector2.RIGHT:
			sprite.play(Strings.ANIM_WALK_RIGHT)
		_:
			sprite.play(Strings.ANIM_WALK_DOWN)
			
func _move_player(coordinate: Vector2) -> void:
	if tween and tween.is_running():
		return
	
	tween = create_tween()
	tween.set_trans(Tween.TRANS_LINEAR)
	tween.tween_property(
		actor,
		"position",
		coordinate,
		0.225
	)
	
	await tween.finished
	
	target_coordinate = Vector2.ZERO
	tween = null
#endregion
