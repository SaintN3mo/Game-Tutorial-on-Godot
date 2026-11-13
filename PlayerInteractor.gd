class_name player_interactor
extends interactor

@export var player : CharacterBody3D
var current: Interactable

func _ready()->void:
	controller = player

func _physics_process(delta: float) -> void:
	var new: Interactable = get_closest()
	
	if new != current:
		if is_instance_valid(current):
			exit_focus(current)
		if new:
			enter_focus(new)
		current = new

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Interact"):
		if is_instance_valid(current):
			interact(current)




func _on_area_exited(area: Area3D) -> void:
	if current == area:
		exit_focus(area)
