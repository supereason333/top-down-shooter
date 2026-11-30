extends VSlider

@onready var label:Label = $Label

func _on_drag_ended(_changed: bool) -> void:
	if !_changed: return
	get_tree().root.content_scale_factor = value
	label.text = "GUI scale: %s" % value
