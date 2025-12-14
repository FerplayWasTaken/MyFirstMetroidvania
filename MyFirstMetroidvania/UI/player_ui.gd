extends CanvasLayer

var number_hearts = 4

@onready var heart = preload("res://UI/player_heart.tscn")

func _ready():	
	initialize_hearts()
	
func _process(delta):
	$Points/Label.text = str(GlobalScript.amount_gems)	

func initialize_hearts():
	number_hearts = GlobalScript.current_health
	
	for i in range(number_hearts):
		instance_heart($Health/Positions.get_child(i).global_position)
		
func instance_heart(heart_pos):
	var heart_instance = heart.instantiate()

	$Health/Hearts.add_child(heart_instance)	
	
	heart_instance.global_position = heart_pos	
	
func update_health():
	for heart in $Health/Hearts.get_children():
		heart.queue_free()
		
	number_hearts = GlobalScript.current_health	
	
	initialize_hearts()
	
		
