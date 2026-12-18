extends Control


onready var animationPlayer = $AnimationPlayer

var text_speed = 0.015
var output = ""
var index = 0
var message_finished = false
var can_message = true



func _ready() -> void:
	$TextBox.text = "%s" % output


func _process(_delta: float) -> void:
	var message = Common.ai_message
	if Common.ai_talk and can_message:
		can_message = false
		animationPlayer.play("Talking")
		$AudioStreamPlayer.stream_paused = false
		$AudioStreamPlayer.play()
		for i in len(message):
			output += message[i]
			$TextBox.text = "%s" % output
			var timer = Timer.new()
			timer.set_wait_time(text_speed)
			timer.set_one_shot(true)
			self.add_child(timer)
			timer.start()
			yield(timer, "timeout")
			timer.queue_free()
		$AudioStreamPlayer.stream_paused = true
		animationPlayer.play(Common.emotion)
		output = ""
		can_message = true
		Common.ai_talk = false
	
