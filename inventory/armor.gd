extends AbstractItem

func _ready():
	stats = ItemDatabase.get_item("Leatherboots")	

func use_item():
	print("Wearing Armor")
