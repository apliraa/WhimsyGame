extends Node2D

var is_walking: bool = false
var move_speed = 20

func _ready() -> void:
	$Thanks.hide()
	
	$AnimatedSprite2D.animation_finished.connect(_on_animation_finished)
	$AnimatedSprite2D.play("default") 

func _process(delta: float) -> void:
	
	if is_walking:
		$AnimatedSprite2D.position.x -= move_speed * delta

func _on_animation_finished() -> void:
	
	if $AnimatedSprite2D.animation == "default":
		
		$AnimatedSprite2D.play("andando")
		is_walking = true
		$Thanks.show()
		
		await get_tree().create_timer(20.0).timeout
		get_tree().change_scene_to_file("res://scenes/MenuUI.tscn")
