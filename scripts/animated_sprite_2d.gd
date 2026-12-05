extends AnimatedSprite2D

func _ready() -> void:
	play("default")
	
	await get_tree().create_timer(20.0).timeout
	
	
