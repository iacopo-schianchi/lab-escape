extends Control


func _process(_delta: float) -> void:
	$YourScoreLabel.text = "Your score: %s" % Common.player_score
