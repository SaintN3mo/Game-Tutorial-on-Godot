class_name Item
extends Resource

enum Rarity{WHITE,BLUE,YELLOW,PURPLE,ORANGE,GREEN}
enum Type{WEAPON,HELMET,SHIELD,CHEST,GLOVES,BOOTS,CONSUMABLE,QUEST}
@export var name: String
@export var icon: Texture2D
@export_multiline var desc: String
@export var rarity: Rarity
@export var type: Type
@export var value: int

signal item_used

func use_item():
	item_used.emit()
	
func drop_item():
	print("Item dropped")
	
