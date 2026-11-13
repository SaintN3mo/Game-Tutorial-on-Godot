extends Node2D

@export var items: Dictionary = {}
@export_dir var item_path = "res://inventory/Items"
func _ready() -> void:
	print(item_path)
	#access our item directory
	var folder = DirAccess.open(item_path)
	#open our folder stream so we can read/write
	if folder:
		folder.list_dir_begin()
		#get the first item 
		var file = folder.get_next()
		
		#loop until we reach the end
		while file != "":
			if folder.current_is_dir():
				print("Next is a directory: " + file)
			else:
				print("Next is a file: " + file)
				#add the item to our dictionary
				#using the name as the key and the loaded resource as the value
				items[file] = load(item_path + "/" + file)
				print(items[file])
				print(len(items))
			#keep getting items if we have them
			file = folder.get_next()
		#close our stream
		folder.list_dir_end()
	else:
		print("Folder Not Found")
	
func get_item(item):
	return items[item + ".tres"]
	
