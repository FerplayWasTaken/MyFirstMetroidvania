extends CharacterBody2D

# Physics
var gravity = 15
var speed = 100
var direction = 1
var jump_height = -400

# State machine
var slime_state = null

var can_jump = false

var hp = 20

enum state {
	idle,
	jumping,
	prepare_jump
}

func _ready():
	pass
	
func _physics_process(delta):
	velocity.y += gravity 
	preprocess_states()
	
	move_and_slide()

func enter_state(state_name):
	slime_state = state_name
	
	match slime_state:
		state.idle:
			velocity.x = 0

		state.prepare_jump:
			$AnimationPlayer.play("jumping")

		state.jumping:
			
			await get_tree().create_timer(0.5).timeout
			can_jump = true

func preprocess_states():
	if (slime_state == state.idle):
		velocity.x = 0

	if (slime_state == state.jumping):
		velocity.x = speed * direction

		# Quando cair no chão, prepara o próximo pulo
		if is_on_floor() and can_jump:
			enter_state(state.prepare_jump)
			can_jump = false

		raycast_wall_detection()

	if (slime_state == state.prepare_jump):
		velocity.x = 0
		raycast_wall_detection()

func small_jump():
	velocity.y = jump_height
	
	enter_state(state.jumping)

func raycast_wall_detection():
	if $RayCast2D.is_colliding():
		direction = direction * -1
		$AnimatedSprite2D.flip_h = !$AnimatedSprite2D.flip_h
		$RayCast2D.target_position.y *= -1
		
func start_boss_fight():
	enter_state(state.prepare_jump)		


func damage():
	hp -= 1
	
	$FlashSprite.flash_sprite()
	
	if hp <= 0:
		queue_free()

func _on_area_2d_body_entered(body):
	if body.name == "Player":
		body.damage()
		
	if body.is_in_group("fire_ball"):
		damage()
