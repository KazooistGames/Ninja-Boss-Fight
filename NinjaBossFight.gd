extends Node

const HOME = "res://Scenes/Map/Home.tscn"

# collision layers:
enum LAYER{
	TERRAIN = 1,
	GUY = 1 << 1,
	OBSTACLES = 1 << 4
}


enum GameState{
	home = 0,
	session = 1,
	loading = 2,
}
var game_state : GameState = GameState.home
var active_map : Map



func load_scene(scene_path : String) -> void:
	
	assert(scene_path != '')
	if active_map == null:
		pass
	elif active_map.scene_file_path == scene_path:
		push_warning('scene already loaded, reloading: ', scene_path)
		
	var scene_prefab = load(scene_path)
	assert(scene_prefab != null)
	
	PlayerInterface.fade_out()
	await PlayerInterface.faded_out	
	
	game_state = GameState.loading
	Lobby.despawn_players()

	var new_map = scene_prefab.instantiate()
	if active_map != null:
		active_map.queue_free()
		
	active_map = new_map
	add_child(active_map)
	
	if active_map.scene_file_path == HOME:
		game_state = GameState.home
		get_window().content_scale_size = active_map.root_chunk.actual_size * Cell.SIZE
		PlayerInterface.menu.toggle(true)
	else:
		game_state = GameState.session
		get_window().content_scale_size = Vector2i(480, 270)
		PlayerInterface.menu.toggle(false)
	if active_map is Map:
		await active_map.built
	PlayerInterface.fade_in()


func quit() -> void:
	if game_state == GameState.loading:
		return
	elif active_map.scene_file_path == HOME:
		get_tree().quit()
	else:
		load_scene(HOME)
		

static func unit_parabola(x:float, period:float):
		var scaled_x = (x-period) / period
		var y = -(pow(scaled_x, 2)) + 1
		return clampf(y, 0.0, 1.0)
