class_name Knight
extends CharacterBody3D

@export var speed: float = 5.0
@export var acceleration: float = 4.0
@export var jump_speed: float = 8.0
@export var mouse_sensitivity: float = 0.001
@export var rotation_speed: float = 12.0
@onready var camera: Node3D = $CamPivot


var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")
var jumping: bool = false
var last_floor = true

@onready var spring_arm_3d: SpringArm3D = $SpringArm3D
@onready var model: Node3D = $Rig
@onready var animation_tree: AnimationTree = $AnimationTree
@onready var animation_state = $AnimationTree.get("parameters/playback")

var attacks = [
	"2H_Melee_Attack_Spinning",
	"2H_Melee_Attack_Chop",
	"2H_Melee_Attack_Slice"
]


func _physics_process(delta: float) -> void:
	if not is_on_floor(): 
		velocity.y += -gravity * delta
	
	get_move_input(delta)
	move_and_slide()
	if velocity.length() > 1.0:
		model.rotation.y = lerp_angle(model.rotation.y, camera.rotation.y, rotation_speed * delta)
	
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = jump_speed
		jumping = true
		animation_tree.set("parameters/conditions/Jumping", jumping)
		animation_tree.set("parameters/conditions/Grounded", false)
	
	if is_on_floor() and not last_floor:
		jumping = false
		animation_tree.set("parameters/conditions/Grounded", true)
		animation_tree.set("parameters/conditions/Jumping",false)
	
	if not is_on_floor() and not jumping:
		animation_state.travel("Jump_Idle")
		animation_tree.set("parameters/conditions/Grounded",false)
	
	last_floor = is_on_floor()
	
func get_move_input(delta):
	var vy = velocity.y
	velocity.y = 0
	var input = Input.get_vector("left","right","forward","back")
	var dir = Vector3(input.x,0,input.y).rotated(Vector3.UP, camera.rotation.y).normalized()
	velocity = lerp(velocity,dir* speed, acceleration * delta)
	var vl = velocity * model.transform.basis
	animation_tree.set("parameters/IWR/blend_position",Vector2(vl.x, -vl.z)/speed)
	velocity.y = vy

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("attack"): 
		animation_state.travel(attacks.pick_random())
		
	

