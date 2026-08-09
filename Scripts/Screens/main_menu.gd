extends CanvasLayer

# Menu Buttons
@export var new_game_button : TextureButton
@export var continue_game_button : TextureButton
@export var about_this_game_button : TextureButton
@export var quit_button : TextureButton

# Relayer Signals
signal new_game_button_pressed
signal continue_game_button_pressed
signal about_this_game_button_pressed
signal quit_button_pressed


# Connecting signals to relayer signals
func _on_new_game_button_pressed() -> void:
	new_game_button_pressed.emit()


func _on_continue_game_button_pressed() -> void:
	continue_game_button_pressed.emit()


func _on_about_this_game_button_pressed() -> void:
	about_this_game_button_pressed.emit()


func _on_quit_button_pressed() -> void:
	quit_button_pressed.emit()
