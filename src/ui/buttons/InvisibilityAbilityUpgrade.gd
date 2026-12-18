extends Button

export var price = 4000


func _ready() -> void:
	if Common.invisibility_unlocked:
		$PriceLabel.text = "%s" % "Owned"
		$PriceLabel.modulate = Color.red
	$PriceLabel.text = "Price: %s" % price
	$TimeLabel.text = "Invisibility time: %s" % Common.invisibility_time


func _on_InvisibilityAbilityUpgrade_button_up() -> void:
	if Common.invisibility_unlocked == false and Common.player_score >= price:
		Common.invisibility_unlocked = true
		Common.player_score -= price
		Common.invisibility_time = 5
		$TimeLabel.text = "Invisibility time: %s" % Common.invisibility_time
		$PriceLabel.text = "%s" % "Owned"
		$PriceLabel.modulate = Color.red


func _on_InvisibilityAbilityUpgrade_button_down():
	if Common.invisibility_unlocked == false and Common.player_score >= price:
		$UIClickSound.play()
	else:
		$ErrorUISound.play()
