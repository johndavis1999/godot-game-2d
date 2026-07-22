extends Area2D

@onready var animatedSprite=$AnimatedSprite2D
@onready var collision=$CollisionShape2D
@onready var pickupSoud=$AudioStreamPlayer2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"): 
		body.addCoins()
		animatedSprite.visible=false
		collision.disabled=true
		pickupSoud.play()
		pickupSoud.finished.connect(_on_sound_finished)
		
func _on_sound_finished():
		queue_free();
