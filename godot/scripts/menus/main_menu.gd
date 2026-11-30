extends Control



func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("uid://t8j5gkqmsyg7")

func _on_tutorial_button_pressed() -> void:
	get_tree().change_scene_to_file("uid://dtx6a1qskita")

func _on_quit_pressed() -> void:
	get_tree().quit()
