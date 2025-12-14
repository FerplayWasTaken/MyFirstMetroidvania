extends CharacterBody2D


var speed = 500

var fire_direction = 0

func _physics_process(delta):
	
	velocity.x = speed * fire_direction
	
	move_and_slide()
	
func shoot_fireball(fire_ball_dir):
	fire_direction = fire_ball_dir
	
	self.scale.x = fire_ball_dir

func explode_fire_ball():
	$AnimatedSprite2D.play("explode")
	
	fire_direction = 0


func _on_area_2d_body_entered(body):
	explode_fire_ball()
	
	await get_tree().create_timer(1).timeout
	queue_free()
