extends Area3D
class_name interactor

var controller: Node3D

func interact(interactable:Interactable) -> void:
	interactable.on_interact.emit(self)

func enter_focus(interactable: Interactable) -> void:
	interactable.on_enter.emit(self)

func exit_focus(interactable:Interactable)-> void:
	interactable.on_exit.emit(self)

func get_closest() -> Interactable:
	var list: Array[Area3D] = get_overlapping_areas()
	var distance: float
	var closest_distance: float = INF
	var closest: Interactable = null

	for interactable in list:
		distance = interactable.global_position.distance_to(global_position)
		# Sets the first interactable in the list as closest
		if distance < closest_distance:
			closest = interactable as Interactable
			closest_distance = distance
	return closest
