class_name AbstractItem

extends Sprite2D

var stats: Item = null:
	set(value): 
		stats = value
		if value != null:
			texture = value.icon
			stats.connect("item_used", use_item)

func _ready():
	stats = ItemDatabase.get_item("Leatherboots")
				
func get_item_data():
	var s = ItemDatabase.get_item("Leatherboots")
	print(s.icon)
	
func use_item():
	print("Using Item")

func _on_area_2d_body_entered(body):
	if body is Player:
		body.add_items(stats)
		call_deferred("reparent", body)
