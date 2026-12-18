extends Control

onready var pause_overlay = $PauseOverlay
onready var pause_help = $PauseOverlay/PauseHelp

const DEATH_MESSAGE = "You Died!"
const PAUSE_MESSAGE = "Paused"
const TIMER_MESSAGE = "Timer Ended!"


var timer_ended = false
var clicked_cursor = preload("res://src/assets/ClickedDefaultMouseCursor.png")
var unclicked_cursor = preload("res://src/assets/UnclickedDefaultMouseCursor.png")


func _ready() -> void:
	get_tree().paused = false
	Common.is_paused = false
	pause_overlay.visible = false
	var _timer_ended_signal = Common.connect("timer_ended", self, "timer_has_ended")
	var _player_died_signal = Common.connect("player_died", self, "player_died")
	$PauseOverlay/PauseLabel.text = "%s" % PAUSE_MESSAGE


func timer_has_ended() -> void:
	$PauseOverlay/PauseLabel.text = "%s" % TIMER_MESSAGE
	timer_ended = true
	pause_help.visible = false
	set_paused(true)


func _process(_delta: float) -> void:
	if Common.is_paused == false:
		pause_overlay.visible = false
	if Common.player_died == false and timer_ended == false:
		$PauseOverlay/PauseLabel.text = "%s" % PAUSE_MESSAGE
		pause_help.visible = true


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause") and not Common.player_died and not timer_ended:
		set_paused(not Common.is_paused)
	elif event.is_action_pressed("left_click"):
		Input.set_custom_mouse_cursor(clicked_cursor, Input.CURSOR_ARROW, Vector2(50, 50))



func player_died() -> void:
	$PauseOverlay/PauseLabel.text = "%s" % DEATH_MESSAGE
	pause_help.visible = false
	set_paused(true)


func set_paused(value: bool) -> void:
	Common.is_paused = value
	if value == true:
		Input.set_custom_mouse_cursor(unclicked_cursor, Input.CURSOR_ARROW, Vector2(50, 50))
	get_tree().paused = value
	pause_overlay.visible = value
	if value == false:
		Common.emit_signal("pause_sounds")
