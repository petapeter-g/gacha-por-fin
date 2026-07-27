extends Node
# Autoload: BackgroundFX
# Agrega a cualquier pantalla: la imagen de fondo + partículas ambiente
# (polvo/brasas/estrellas subiendo) + un shimmer de luz pulsante encima.
# Uso: BackgroundFX.apply(self, "res://assets/backgrounds/menu.png")

const SHIMMER_SHADER := """
shader_type canvas_item;
render_mode blend_add;
uniform float speed = 1.0;
void fragment() {
	float flicker = 0.05 + 0.03 * sin(TIME * speed * 2.0) + 0.02 * sin(TIME * speed * 5.3);
	COLOR = vec4(1.0, 0.85, 0.55, flicker);
}
"""

func apply(control: Control, texture_path: String, particle_color: Color = Color(1, 0.85, 0.5)) -> void:
	if not ResourceLoader.exists(texture_path):
		return

	# 1. Imagen de fondo, estirada a pantalla completa
	var bg := TextureRect.new()
	bg.texture = load(texture_path)
	bg.stretch_mode = TextureRect.STRETCH_SCALE
	bg.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	control.add_child(bg)
	control.move_child(bg, 0)

	# 2. Partículas ambiente (polvo/brasas/estrellas subiendo desde abajo)
	var particles := GPUParticles2D.new()
	particles.amount = 24
	particles.lifetime = 7.0
	particles.preprocess = 3.0
	var pmat := ParticleProcessMaterial.new()
	pmat.direction = Vector3(0, -1, 0)
	pmat.spread = 10.0
	pmat.gravity = Vector3(0, -8, 0)
	pmat.initial_velocity_min = 5.0
	pmat.initial_velocity_max = 14.0
	pmat.scale_min = 0.6
	pmat.scale_max = 1.6
	pmat.color = particle_color
	pmat.emission_shape = ParticleProcessMaterial.EMISSION_SHAPE_BOX
	pmat.emission_box_extents = Vector3(560.0, 4.0, 1.0)
	particles.process_material = pmat
	particles.position = Vector2(540, 1900)
	control.add_child(particles)
	control.move_child(particles, 1)

	# 3. Shimmer: luz cálida pulsante suave sobre todo el fondo
	var shimmer := ColorRect.new()
	shimmer.mouse_filter = Control.MOUSE_FILTER_IGNORE
	shimmer.set_anchors_preset(Control.PRESET_FULL_RECT)
	var shader := Shader.new()
	shader.code = SHIMMER_SHADER
	var shader_mat := ShaderMaterial.new()
	shader_mat.shader = shader
	shimmer.material = shader_mat
	control.add_child(shimmer)
	control.move_child(shimmer, 2)
