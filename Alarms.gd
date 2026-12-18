extends Node2D


func _ready() -> void:
	var _timer_alert = Common.connect("timer_alert", self, "timer_ending")


func timer_ending() -> void:
	$AnimationPlayer.play("Alarms")
	$AudioStreamPlayer.play()
	var timer = Timer.new()
	timer.set_wait_time(20)
	timer.set_one_shot(true)
	self.add_child(timer)
	timer.start()
	yield(timer, "timeout")
	timer.queue_free()
	$AudioStreamPlayer.stream_paused = true
