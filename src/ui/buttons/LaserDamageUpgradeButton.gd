extends Button



func _process(_delta: float) -> void:
	$PriceLabel.text = "Price: %s" % Common.laser_price
	$LevelLabel.text = "Level: %s/6" % Common.laser_damage_upgrade_level
	$DamageLabel.text = "Damage: %s" % Common.laser_damage


func _on_LaserDamageUpgradeButton_button_up() -> void:
	if Common.laser_damage_upgrade_level < 6 and Common.player_score >= Common.laser_price:
		Common.laser_damage_upgrade_level += 1
		Common.laser_damage += 0.5
		Common.player_score -= Common.laser_price
		Common.laser_price *= 2
		


func _on_LaserDamageUpgradeButton_button_down():
	if Common.laser_damage_upgrade_level < 6 and Common.player_score >= Common.laser_price:
		$UIClickSound.play()
	else:
		$ErrorUISound.play()
