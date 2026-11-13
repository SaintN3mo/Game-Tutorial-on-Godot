extends Node3D

var is_open: bool = false

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _open() -> void:
	is_open = true
	animation_player.play("open")

func _on_interactable_on_enter(interactor):
	pass # Replace with function body.


func _on_interactable_on_exit(interactor):
	pass # Replace with function body.


func _on_interactable_on_interact(interactor):
	if not is_open:
		$interactable.queue_free()
		_open()

