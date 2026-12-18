extends Node


signal player_died
signal score_updated
signal enemy_hit
signal timer_alert
signal timer_ended
signal approaching_boss
signal can_open_door
signal boss_died
signal pause_sounds

var recharge_price = 750
var recharge_upgrade_level = 1
var recharge_speed = 2

var laser_price = 750
var laser_damage_upgrade_level = 1
var laser_damage = 4

var invisibility_unlocked = false
var invisibility_time = 0
var player_is_invisible = false

var sword_price = 750
var sword_upgrade = 1
var sword_damage = 12

var final_boss_shooting = false
var boss_position = Vector2()
var companion_target_position = Vector2()
var can_shoot = true
var emotion = "Happy"
var level_number = 0
var player_health = 25
var targeted = false
var player_damage = false
var damage_amount = 0
var boss_health = 100
var ai_talk = false
var is_paused = false
var player_died = false
var ai_message : String
var player_position = Vector2()
var player_score = 0
var end_position = Vector2()
var unclicked_cursor = preload("res://src/assets/UnclickedDefaultMouseCursor.png")
var current_level = "res://src/levels/TutorialLevel.tscn"
var start_score : int
var start_health : int


func _ready() -> void:
	Input.set_custom_mouse_cursor(unclicked_cursor, Input.CURSOR_ARROW, Vector2(50, 50))
	
	# Prevent warnings
	if false:
		emit_signal("score_updated")
		emit_signal("enemy_hit")
		emit_signal("timer_alert")
		emit_signal("timer_ended")
		emit_signal("approaching_boss")
		emit_signal("can_open_door")
		emit_signal("boss_died")
		emit_signal("pause_sounds")


func _input(event):
	if event.is_action_pressed("reset"):
		player_score = 0
		sword_price = 750
		sword_upgrade = 1
		sword_damage = 12
		recharge_price = 750
		recharge_upgrade_level = 1
		recharge_speed = 2
		laser_price = 750
		laser_damage_upgrade_level = 1
		laser_damage = 4
		invisibility_unlocked = false
		invisibility_time = 0
		player_is_invisible = false
		

func reset_values() -> void:
	Common.start_health = Common.player_health
	Common.start_score = Common.player_score


func _process(_delta: float) -> void:
	if player_died:
		emit_signal("player_died")
