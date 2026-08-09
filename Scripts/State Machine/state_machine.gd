extends Node
class_name StateMachine

@export var initial_state: State


var states: Dictionary = {}
var current_state: State
var current_state_name: String


func _ready() -> void:
	for child in get_children():
		if child is State:
			states[child.name.to_lower()] = child
			child.transition.connect(transition_to)
	
	if initial_state:
		current_state = initial_state
		current_state_name = initial_state.name.to_lower()
		initial_state._on_enter()

func _process(delta: float) -> void:
	if current_state: 
		current_state._on_process(delta)
	else:
		push_error(Errors.CURRENT_STATE_EMPTY)

func _physics_process(delta: float) -> void:
	if current_state:
		current_state._on_physics_process(delta)
		current_state._on_next_transitions()
	else:
		push_error(Errors.CURRENT_STATE_EMPTY)

func transition_to(state_name: String, data: Dictionary = {}) -> void:
	if current_state_name == state_name.to_lower():
		return

	var new_state: State = states.get(state_name.to_lower())
	if not new_state:
		return
	
	if current_state:
		current_state._on_exit()
	
	new_state._on_enter(data)
	current_state = new_state
	current_state_name = new_state.name.to_lower()
	
	print("New state: %s" % current_state_name)
