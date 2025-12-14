extends Node2D

@export var amplitude: float = 24.0   # “altura” da onda (quantos pixels pra cima/baixo)
@export var frequency: float = 1.0    # oscilações por segundo (1.0 = sobe/desce 1x por segundo)
@export var phase_offset: float = 0.0 # fase inicial (em segundos) pra desincronizar vários inimigos

var _base_y: float      # posição Y inicial (ponto médio)
var _t: float = 0.0     # tempo acumulado

func _ready() -> void:
	_base_y = position.y
	_t = phase_offset

func _process(delta: float) -> void:
	_t += delta
	# senoide: vai de -1 a 1; multiplicamos pela amplitude e somamos a base
	position.y = _base_y + sin(_t * TAU * frequency) * amplitude

	$AnimatedSprite2D.play("gem")


func _on_area_2d_body_entered(body):
	if body.name == "Player":
		GlobalScript.amount_gems += 1
		
		queue_free()
