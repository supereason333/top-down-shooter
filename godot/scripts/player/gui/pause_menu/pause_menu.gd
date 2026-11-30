extends CanvasLayer

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		if visible:
			hide()
			get_tree().paused = false
		else:
			show()
			get_tree().paused = true
		get_viewport().set_input_as_handled()


func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("uid://2bgw54yhsy6p")

func _on_tree_exiting() -> void:
	get_tree().paused = false
