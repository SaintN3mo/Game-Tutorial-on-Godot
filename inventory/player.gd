class_name Player
extends CharacterBody2D

@onready var actions = %Actions

func _physics_process(delta):
	velocity = Input.get_vector("ui_left","ui_right","ui_up","ui_down") * 200
	move_and_slide()

func _input(event):
	if event.is_action_pressed("use"):
		use_item()
	if event.is_action_pressed("drop"):
		drop_item()
		
func add_items(item):
	actions.add_item(item)

func use_item():
	actions.use_item()
	
func drop_item():
	actions.drop_item()

