extends Node2D

@export var flash_material_path = preload("res://Shaders/flash_sprite.gdshader")

func flash_sprite():
	var sprite = get_parent().get_node("AnimatedSprite2D")
	
	var flash_material := ShaderMaterial.new()
	flash_material.shader = flash_material_path
	
	sprite.material = flash_material
	start_flash_sequence(flash_material)
	
func start_flash_sequence(mat):
	mat.set_shader_parameter("White_Out", 1.0)    

	await get_tree().create_timer(.2).timeout

	mat.set_shader_parameter("White_Out", 0)
