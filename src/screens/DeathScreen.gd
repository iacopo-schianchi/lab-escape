extends Control

onready var pause_overlay = $PauseOverlay


func _process(_delta: float) -> void:
	if Common.player_died:
		death_screen(true)
	if Common.is_paused == false:
		death_screen(false)


func _ready() -> void:
	get_tree().paused = false
	Common.is_paused = false
	pause_overlay.visible = false


func death_screen(value: bool) -> void:
	Common.is_paused = value
	if value:
		Input.set_custom_mouse_cursor(null)
	get_tree().paused = value
	pause_overlay.visible = value
