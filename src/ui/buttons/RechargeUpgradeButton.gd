extends Button



func _process(_delta: float) -> void:
	$PriceLabel.text = "Price: %s" % Common.recharge_price
	$LevelLabel.text = "Level %s/5" % Common.recharge_upgrade_level
	$TimeLabel.text = "Recharge time: %s" % Common.recharge_speed


func _on_RechargeUpgradeButton_button_up() -> void:
	if Common.recharge_upgrade_level < 5 and Common.player_score >= Common.recharge_price:
		Common.recharge_upgrade_level += 1
		Common.recharge_speed -= 0.2
		Common.player_score -= Common.recharge_price
		Common.recharge_price *= 2


func _on_RechargeUpgradeButton_button_down():
	if Common.recharge_upgrade_level < 5 and Common.player_score >= Common.recharge_price:
		$UIClickSound.play()
	else:
		$ErrorUISound.play()
