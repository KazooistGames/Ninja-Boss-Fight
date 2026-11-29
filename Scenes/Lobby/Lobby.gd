extends Node

'''
manages player connectivity and provides gameplay harness lifecycle API
'''

var player_guys : Array[Guy] = []

@onready var guy_prefab := preload("res://Scenes/Guy/Archetypes/Swordsman/Swordsman.tscn")

func spawn_player() -> Guy:
	var new_guy : Guy = guy_prefab.instantiate()
	player_guys.append(new_guy)
	add_child(new_guy)
	var harness : GameplayHarness = GameplayHarness.new()
	new_guy.add_child(harness)
	PlayerInterface.camera.target_guy = new_guy
	new_guy.position = Vector2(500, -100)
	
	#TODO: DELETE THE DUMMY
	var dummy : Guy = guy_prefab.instantiate()
	add_child(dummy)
	dummy.position.x = 500
	return new_guy
	
	
func despawn_players():
	for guy in player_guys:
		guy.queue_free()
	player_guys.clear()
	PlayerInterface.camera.target_guy = null
