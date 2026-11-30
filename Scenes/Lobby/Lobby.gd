extends Node

'''
manages player connectivity and provides gameplay harness lifecycle API
'''

var player_guys : Array[Guy] = []
var player_harnesses : Array[GameplayHarness] = []

@onready var guy_prefab := preload("res://Scenes/Guy/Archetypes/Swordsman/Swordsman.tscn")

func spawn_player(position : Vector2i = Vector2i(250, -50)) -> Guy:
	var new_guy : Guy = guy_prefab.instantiate()
	player_guys.append(new_guy)
	add_child(new_guy)
	
	var new_harness : GameplayHarness = GameplayHarness.new()
	player_harnesses.append(new_harness)
	new_guy.add_child(new_harness)
	
	PlayerInterface.camera.target_guy = new_guy
	new_guy.position = position
	
	#TODO: DELETE THE DUMMY
	var dummy : Guy = guy_prefab.instantiate()
	add_child(dummy)
	dummy.position = position
	return new_guy
	
	
func despawn_players():
	for guy in player_guys:
		guy.queue_free()
	player_guys.clear()
	PlayerInterface.camera.target_guy = null
