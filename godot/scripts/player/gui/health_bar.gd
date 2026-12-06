extends ProgressBar

@onready var label:Label = $Label
@onready var health:BasicHealth = %Health

func _ready() -> void:
	max_value = health.max_health

func _process(_delta: float) -> void:
	value = health.health
	label.text = "%s / %s" % [health.health, health.max_health]
