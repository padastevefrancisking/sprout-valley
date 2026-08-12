extends StaticBody2D

@export var sprite: AnimatedSprite2D
@export var collision_shape: CollisionShape2D
@export var interactable_component: InteractableComponent


func _ready() -> void:
	interactable_component.interactable_activated.connect(_on_interactable_activated)
	interactable_component.interactable_deactivated.connect(_on_interactable_deacactivated)
	collision_layer = 1
	
func _on_interactable_activated() -> void:
	sprite.play("open_door")
	collision_layer = 2
	
func _on_interactable_deacactivated() -> void:
	sprite.play("close_door")
	collision_layer = 1
