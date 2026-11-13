extends Node3D

var is_open: bool = false

@export var large_scale: Vector3
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _resize(sc: Vector3) -> void:
	var tween: Tween = get_tree().create_tween()
	tween.tween_property(self, "scale", Vector3(sc), 1).set_trans(Tween.TRANS_BOUNCE)

func _open() -> void:
	is_open = true
	animation_player.play("open")
	
func _on_interactable_on_enter(interactor) -> void:
	if not is_open:
		_resize(large_scale)


func _on_interactable_on_exit(interactor) -> void:
	_resize(Vector3.ONE)


func _on_interactable_on_interact(interactor) -> void:
	if not is_open:
		_resize(Vector3.ONE)
		$Interactable.queue_free()
		_open()
