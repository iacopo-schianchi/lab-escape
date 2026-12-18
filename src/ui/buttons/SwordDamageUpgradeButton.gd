extends Button




func _process(_delta: float) -> void:
	$PriceLabel.text = "Price: %s" % Common.sword_price
	$LevelLabel.text = "Level: %s/6" % Common.sword_upgrade
	$DamageLabel.text = "Damage: %s" % Common.sword_damage


func _on_SwordDamageUpgradeButton_button_up() -> void:
	if Common.sword_upgrade < 6 and Common.player_score >= Common.sword_price:
		Common.sword_upgrade += 1
		Common.sword_damage += 1.5
		Common.player_score -= Common.sword_price
		Common.sword_price *= 2
		



func _on_SwordDamageUpgradeButton_button_down():
	if Common.sword_upgrade < 6 and Common.player_score >= Common.sword_price:
		$UIClickSound.play()
	else:
		$ErrorUISound.play()
