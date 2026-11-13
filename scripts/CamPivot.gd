extends Node3D
class_name cam_input

@export var tilt_min: float = -90
@export var tilt_max: float = 30
@export var sensitivity: float = 0.002

func _process(delta: float) -> void:
	get_rotation_input(delta)
	get_tilt_input(delta)
			
func get_rotation_input(delta: float) -> void:
	if Input.is_action_pressed("cam_left"): 
		rotation.y += 1.0 * delta
	if Input.is_action_pressed("cam_right"): 
		rotation.y -= 1.0 * delta
	
func get_tilt_input(delta: float) -> void:
	if Input.is_action_pressed("cam_down"): 
		rotation.x += 0.3 * delta
	if Input.is_action_pressed("cam_up"): 
		rotation.x -= 0.3 * delta	
	rotation_degrees.x = clamp(rotation_degrees.x, tilt_min, tilt_max)

func _input(event) -> void:
	if event is InputEventMouseMotion and event.button_mask & 2:
		rotation.y -= event.relative.x * sensitivity
		rotation.x -= event.relative.y * sensitivity
