extends Node

const clear_color : Color = Color(Color.BLACK, 0.0)



var tween : Tween

@onready var menu : MainMenu = $Menu
@onready var camera : GameplayCamera = $Camera
@onready var curtains : ColorRect = $Curtains

signal faded_in 
signal faded_out


func _ready():
	fade_in(3)
	
	
# always processed
func _input(event: InputEvent) -> void:
	if NinjaBossFight.game_state == NinjaBossFight.GameState.boot:
		if event.is_pressed():
			NinjaBossFight.load_scene(NinjaBossFight.HOME)
	elif event.is_action_pressed('Escape'):
		menu.toggle()


func fade_in(period : float = 0.75):
	if tween:
		tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_CIRC)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property(curtains, 'color', clear_color, period)
	tween.tween_callback(func ():
		curtains.visible = false 
		faded_in.emit()
		)

func fade_out(period : float = 1.5):
	curtains.visible = true
	if tween:
		tween.kill()
	tween = create_tween()
	tween.set_trans(Tween.TRANS_CIRC)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property(curtains, 'color', Color.BLACK, period)
	tween.tween_callback(func ():
		faded_out.emit()
		)
		
		
