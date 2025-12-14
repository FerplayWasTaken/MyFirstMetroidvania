extends CharacterBody2D
# Movimento vertical simples (sobe e desce)

@export var amplitude: float = 24.0   # “altura” da onda (quantos pixels pra cima/baixo)
@export var frequency: float = 0.5    # oscilações por segundo (1.0 = sobe/desce 1x por segundo)
@export var phase_offset: float = 0.0 # fase inicial (em segundos) pra desincronizar vários inimigos

var _base_y: float      # posição Y inicial (ponto médio)
var _t: float = 0.0     # tempo acumulado

var hp = 3

var is_dead = false

func _ready() -> void:
	_base_y = position.y
	_t = phase_offset

func _process(delta: float) -> void:
	if !is_dead:
		_t += delta
		# senoide: vai de -1 a 1; multiplicamos pela amplitude e somamos a base
		position.y = _base_y + sin(_t * TAU * frequency) * amplitude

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
