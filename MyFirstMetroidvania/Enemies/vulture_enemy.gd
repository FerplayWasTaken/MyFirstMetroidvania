extends CharacterBody2D

@export var speed: float = 120.0       # quão rápido voa
@export var stop_distance: float = 48.0 # distância mínima para parar (não grudar no player)

var player: Node2D = null

func _ready() -> void:
	# Tenta achar o primeiro nó no grupo "player"
	var found = get_tree().get_nodes_in_group("player")
	if found.size() > 0:
		player = found[0] as Node2D

func _physics_process(delta: float) -> void:
	if player == null or not is_instance_valid(player):
		return  # se não achou o player, não faz nada

	# Vetor até o player
	var to_player := player.global_position - global_position
	var distance := to_player.length()

	# Se estiver longe, anda em direção; se estiver perto, para
	if distance > stop_distance:
		var direction := to_player.normalized()
		velocity = direction * speed
	else:
		velocity = Vector2.ZERO

	move_and_slide()

	# (Opcional) virar o sprite conforme o movimento:
	if has_node("Sprite2D") and abs(velocity.x) > 1.0:
		$Sprite2D.flip_h = velocity.x < 0.0
	# Se você usa AnimatedSprite2D, troque Sprite2D por AnimatedSprite2D.
