extends Node


var gameData = {
	"score" : Common.player_score,
	"level" : Common.current_level,
	"recharge_speed" : Common.recharge_speed,
	"recharge_level" : Common.recharge_upgrade_level,
	"recharge_price" : Common.recharge_price,
	"laser_damage" : Common.laser_damage,
	"laser_damage_upgrade_level" : Common.laser_damage_upgrade_level,
	"laser_price" : Common.laser_price,
	"invisibility_unlocked" : Common.invisibility_unlocked,
	"invisibility_time" : Common.invisibility_time,
	"sword_damage" : Common.sword_damage,
	"sword_upgrade" : Common.sword_upgrade,
	"sword_price" : Common.sword_price,
}


var saveGameFileName: String = "user://playerData.txt"


func _ready() -> void:
	self.loadData()


func editData() -> void:
	gameData.score = Common.player_score
	gameData.level = Common.current_level
	gameData.recharge_speed = Common.recharge_speed
	gameData.recharge_level = Common.recharge_upgrade_level
	gameData.recharge_price = Common.recharge_price
	gameData.laser_damage = Common.laser_damage
	gameData.laser_damage_upgrade_level = Common.laser_damage_upgrade_level
	gameData.laser_price = Common.laser_price
	gameData.invisibility_unlocked = Common.invisibility_unlocked
	gameData.invisibility_time = Common.invisibility_time
	gameData.sword_damage = Common.sword_damage
	gameData.sword_upgrade = Common.sword_upgrade
	gameData.sword_price = Common.sword_price


func saveData() -> void:
	self.editData()
	
	var saveFile = File.new()
	saveFile.open(saveGameFileName, File.WRITE)
	saveFile.store_line(to_json(gameData))
	
	saveFile.close()


func loadData() -> void:
	var dataFile = File.new()
	
	if not dataFile.file_exists(saveGameFileName):
		return
	
	dataFile.open(saveGameFileName, File.READ)
	
	while dataFile.get_position() < dataFile.get_len():
		var nodeData = parse_json(dataFile.get_line())
		
		# Add after running game
		gameData.score = nodeData["score"]
		gameData.level = nodeData["level"]
		gameData.recharge_speed = nodeData["recharge_speed"]
		gameData.recharge_level = nodeData["recharge_level"]
		gameData.recharge_price = nodeData["recharge_price"]
		gameData.laser_damage = nodeData["laser_damage"]
		gameData.laser_damage_upgrade_level = nodeData["laser_damage_upgrade_level"]
		gameData.laser_price = nodeData["laser_price"]
		gameData.invisibility_unlocked = nodeData["invisibility_unlocked"]
		gameData.invisibility_time = nodeData["invisibility_time"]
		gameData.sword_damage = nodeData["sword_damage"]
		gameData.sword_upgrade = nodeData["sword_upgrade"]
		gameData.sword_price = nodeData["sword_price"]
	
	set_values()
	dataFile.close()


func set_values() -> void:
	Common.player_score = gameData.score
	Common.current_level = gameData.level
	Common.recharge_speed = gameData.recharge_speed 
	Common.recharge_upgrade_level = gameData.recharge_level
	Common.recharge_price = gameData.recharge_price
	Common.laser_damage = gameData.laser_damage
	Common.laser_damage_upgrade_level = gameData.laser_damage_upgrade_level
	Common.laser_price = gameData.laser_price
	Common.invisibility_unlocked = gameData.invisibility_unlocked 
	Common.invisibility_time = gameData.invisibility_time
	Common.sword_damage = gameData.sword_damage
	Common.sword_upgrade = gameData.sword_upgrade
	Common.sword_price = gameData.sword_price


func _notification(what):
	if what == MainLoop.NOTIFICATION_WM_QUIT_REQUEST:
		self.saveData()
		get_tree().quit()
