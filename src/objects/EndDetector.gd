extends Area2D


export (String, FILE) var next_scene_path: = "res://src/screens/HomeScreen.tscn"


func _on_EndDetector_area_entered(area: Area2D) -> void:
	if area.name == "EnemyDetector":
		Common.level_number += 1
		var _next_scene = get_tree().change_scene(next_scene_path)
		
		if next_scene_path !=  "res://src/screens/HomeScreen.tscn":
			Common.current_level = next_scene_path
		else:
			next_scene_path = "res://src/levels/TutorialLevel.tscn"
			Common.current_level = next_scene_path
		

