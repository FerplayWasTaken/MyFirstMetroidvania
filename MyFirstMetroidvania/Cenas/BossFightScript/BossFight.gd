extends Node2D

@onready var player = get_tree().get_current_scene().get_node("Player")

func _on_area_2d_body_entered(body):
	if body.name == "Player":
		player.get_node("Camera2D").limit_right = 800
		
		$BossColisions/Wall/CollisionShape2D.set_deferred("disabled", false)
		
		$SlimeBoss.start_boss_fight()
		
		$BossColisions/Area2D.queue_free()
