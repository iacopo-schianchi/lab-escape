extends Control

export var time = 60
export var enabled = true

var timer = Timer.new()


func _ready() -> void:
	timer.set_wait_time(1)
	timer.set_one_shot(true)
	self.add_child(timer)
	$Timer.text = "%s" % time
	if enabled:
		while true:
			timer.start()
			yield(timer, "timeout")
			time -= 1
			$Timer.text = "%s" % time
			if time == 20:
				Common.emit_signal("timer_alert")
			if time <= 0:
				Common.emit_signal("timer_ended")
				Common.player_health = 25
				timer.queue_free()
