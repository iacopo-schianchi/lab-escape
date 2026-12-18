extends Control


var text_speed = 0.07
var message = "Ciao mamma bella. Come va?"
var output = ""
var index = 0


func _ready() -> void:
	$TextBox.text = "%s" % output


func _process(delta: float) -> void:
	if Common.ai_talk:
		for i in len(message):
			if index < len(message):
				break
			output += message[index]
			$TextBox.text = "%s" % output
			var timer = Timer.new()
			timer.set_wait_time(text_speed)
			timer.set_one_shot(true)
			self.add_child(timer)
			timer.start()
			yield(timer, "timeout")
			index += 1
