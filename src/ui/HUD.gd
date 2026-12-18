extends Control


func _ready() -> void:
	$ScoreLabel.text = "Score: %s" % Common.player_score
	var _score_updated_signal = Common.connect("score_updated", self, "update_score_label")
	var _approaching_boss = Common.connect("approaching_boss", self, "boss_near")
	var _boss_died = Common.connect("boss_died", self, "remove_bar")


func _process(_delta: float) -> void:
	$BossHealthBar.value = Common.boss_health
	# PROBLE: MAX VALUE
	if Common.boss_health <= 0:
		remove_bar()


func remove_bar() -> void:
	$BossHealthBar.visible = false


func boss_near() -> void:
	$BossHealthBar.max_value = Common.boss_health
	$BossHealthBar.value = Common.boss_health
	$BossHealthBar.visible = true


func update_score_label() -> void:
	$ScoreLabel.text = "Score: %s" % Common.player_score
