class_name Home extends Map


func _ready() -> void:
	
	NinjaBossFight.active_map = self
	super._ready()
	build()
	print(root_chunk.actual_size)
