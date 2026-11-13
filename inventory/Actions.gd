extends HBoxContainer

#on load grab all of the slot nodes
@onready var slots = get_children()

#add an item
func add_item(item):
	for slot in slots:
		if slot.stats == null:
			slot.stats = item
			return

#use the item by calling the signal
func use_item(index = 0):
	if slots[index].stats != null:
		slots[index].stats.use_item()
