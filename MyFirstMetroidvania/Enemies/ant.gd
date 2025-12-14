extends CharacterBody2D

var speed = 50
var direction = -1

var gravity = 10

var hp = 5
var is_dead = false

func _physics_process(delta):

	if !is_dead:

		change_direction()

		velocity.x = speed * direction
		
		velocity.y += gravity

		move_and_slide()
	
func change_direction():
	if !$RayCast2D.is_colliding():
		$AnimatedSprite2D.flip_h = !$AnimatedSprite2D.flip_h
		
		$RayCast2D.position.x = $RayCast2D.position.x * -1
		
		direction *= -1
		
func damage():
	hp -= 1
	
	$FlashSprite.flash_sprite()
	
	if hp <= 0:
		is_dead = true
		$AnimatedSprite2D.play("death")
		
		await get_tree().create_timer(1).timeout
		queue_free()
		

func _on_area_2d_body_entered(body):
	if body.name == "Player" and !is_dead:
		body.damage()
		
	if body.is_in_group("fire_ball") and !is_dead:
		damage()	
