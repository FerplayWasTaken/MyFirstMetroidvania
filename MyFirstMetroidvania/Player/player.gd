extends CharacterBody2D

#física
var speed = 125
var gravity = 10

var direction = 1
var last_direction = 1

var jump_force = -300

#vida
var hp = 4
var is_dead = false
var playing_death_aniamtion = false

#states
var player_state = null
var pass_state = null
enum state {
	idle,
	running,
	jumping,
	falling,
	attacking,
	damaged,
	death
}
var can_change_state = true	

#preload scenes
@onready var fire_ball = preload("res://Projéteis/fire_ball.tscn")

func _physics_process(delta):
	if can_change_state:
		preprocess_states()
	
	if !is_dead:
	
		change_direction()
		
		if Input.is_action_just_pressed("ui_accept"):
			enter_state(state.attacking)
		
		if is_on_floor():
			if Input.is_action_just_pressed("jump"):
				enter_state(state.jumping)
			
			if velocity.y == 0 and (player_state != state.attacking):
				
				if Input.is_action_pressed("move_left") or Input.is_action_pressed("move_right"):
					enter_state(state.running)	
				else:
					enter_state(state.idle)
								
		else:
			if velocity.y > 0:
				enter_state(state.falling)		
				
		velocity.y += gravity

			
	move_and_slide()
	
func enter_state(state_name):
	pass_state = player_state
	
	player_state = state_name
	
	match player_state:
		state.idle:
			pass
		state.running:
			pass
		state.jumping:
			velocity.y += jump_force
		state.falling:		
			pass
		state.attacking:	
			$AnimationPlayer.play("attack")
			
		state.damaged:
			$AnimationPlayer.play("damage")
			
			$AnimatedSprite2D.play("damage")
			velocity.x = -last_direction * 150
			velocity.y = -100
			
			await get_tree().create_timer(.25).timeout
			
			can_change_state = true	
		state.death:
			velocity.y = 0	
			
			play_death_animation()
			
func preprocess_states():
	if (player_state == state.idle):
		$AnimatedSprite2D.play("idle")
		
		velocity.x = 0
		
	if (player_state == state.running):
		$AnimatedSprite2D.play("running")
		
		velocity.x = direction * speed
							
		
	if (player_state == state.jumping):
		$AnimatedSprite2D.play("jump")
		
		velocity.x = direction * speed
		
		
	if (player_state == state.falling):
		$AnimatedSprite2D.play("fall")	
		
		velocity.x = direction * speed
			
		
	if (player_state == state.damaged):
		$AnimatedSprite2D.play("damage")	
		
		return
		
	if (player_state == state.attacking):	
		velocity.x = direction * speed
		
		change_direction()				
		
	if (player_state == state.death):
		$AnimatedSprite2D.play("death")
		
		velocity.x = 0
		
		if playing_death_aniamtion:
			velocity.y += gravity		
	
func change_direction():
	if Input.is_action_pressed("move_right"):
		direction = 1
		$FirePos.position.x = 11
		last_direction = direction
		
	elif Input.is_action_pressed("move_left"):
		direction = -1
		$FirePos.position.x = -11
		
		last_direction = direction
		
	else:
		
		direction = 0		
	
	
	if direction > 0:
		$AnimatedSprite2D.flip_h = false
	if direction < 0:
		$AnimatedSprite2D.flip_h = true	
		
func fire_ball_attack():
	var fire_ball_instance = fire_ball.instantiate()
	
	get_tree().get_current_scene().add_child(fire_ball_instance)
	fire_ball_instance.shoot_fireball(last_direction)
	fire_ball_instance.global_position = $FirePos.global_position 
		
func damage():
	hp -= 1	
	
	GlobalScript.current_health = hp
	
	$PlayerUI.update_health()
	
	if hp <= 0 and !is_dead:
		
		enter_state(state.death)
		
		is_dead = true	
		
	else:
		enter_state(state.damaged)	
		can_change_state = false
		
func play_death_animation():
	await get_tree().create_timer(.5).timeout
	playing_death_aniamtion = true
	velocity.y += -300
	
	$CollisionShape2D.queue_free()
	
	await get_tree().create_timer(3).timeout
	
	GlobalScript.current_health = 4
	get_tree().change_scene_to_file("res://Cenas/world1.tscn")
		
		
func choose_animation():
	if velocity.y == 0:
		if velocity.x != 0:
			$AnimatedSprite2D.play("running")
		else:
			$AnimatedSprite2D.play("idle")
	else:
		if velocity.y > 0:
			$AnimatedSprite2D.play("fall")	
		else:
			$AnimatedSprite2D.play("jump")
			
							
func _on_animation_player_animation_finished(anim_name):
	if anim_name == "attack":
		player_state = pass_state
