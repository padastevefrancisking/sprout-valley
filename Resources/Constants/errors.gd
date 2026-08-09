extends Node
class_name Errors

const CURRENT_STATE_EMPTY: String = "Current State is empty"

static func DATA_NOT_FOUND(var_name: String, state_name: String) -> String:
	return "%s: %s not found in data dictionary" % [var_name, state_name]
