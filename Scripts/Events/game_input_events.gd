# Class that handles input events
class_name GameInputEvents

static var direction: Vector2

static func movement_input() -> Vector2:
	direction = Input.get_vector(
		Strings.INPUT_LEFT,
		Strings.INPUT_RIGHT,
		Strings.INPUT_UP,
		Strings.INPUT_DOWN
	)
	
	return direction

static func is_movement_input() -> bool:
	return not direction == Vector2.ZERO

static func use_tool() -> bool:
	var use_tool_value = Input.is_action_just_pressed(Strings.INPUT_HIT)
	
	return use_tool_value
