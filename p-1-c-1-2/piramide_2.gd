# Figura octaedro
extends Node3D
@export var v_superior: float = 1.0
@export var v_inferior: float = -1.0
@export var lado: float = 1.0

# Figura esfera
@export var radio_esfera: float = lado * 0.9
@export var altura_esfera: float = lado * 1.9

# Variables globales
var octaedro = MeshInstance3D.new()
var material = StandardMaterial3D.new()

var esfera = MeshInstance3D.new()
var material_esfera = StandardMaterial3D.new()

# Cargar el nodo externo
var modo = load("res://modos_malla.gd")

# Crear los puntos del Octaedro
var p1 = Vector3(-lado/2.0, 0, -lado/2.0)
var p2 = Vector3( lado/2.0, 0, -lado/2.0)
var p3 = Vector3( lado/2.0, 0, lado/2.0)
var p4 = Vector3(-lado/2.0, 0, lado/2.0)
var p5 = Vector3(0, v_superior, 0)
var p6 = Vector3(0, v_inferior, 0) 

# Crear un vector de caras como triángulos aislados
var caras= [[p1, p2, p5], [p2, p3, p5], [p3, p4, p5], [p4, p1, p5],
[p2, p1, p6], [p3, p2, p6], [p4, p3, p6], [p1, p4, p6]]

# Colores
var albedo = Color(0.9,0.4,0.1, 1.0)

var colores = [Color(0.0, 0.0, 0.5, 0.5), Color(0.0, 1.0, 0.0, 0.5),
Color(1.0, 0.0, 0.5, 0.5), Color(0.5, 1.0, 0.0, 0.5),
Color(0.2, 1.0, 0.5, 0.5), Color(1.0, 1.0, 0.0, 0.5),
Color(0.2, 0.2, 1.0, 0.5), Color(0.0, 1.0, 1.0, 0.5)]

var color_vertex = [
	Color(0.0, 0.0, 0.5, 0.5),   # azul oscuro semitransparente
	Color(0.0, 1.0, 0.0, 0.5),   # verde semitransparente
	Color(1.0, 0.0, 0.5, 0.5),   # rosa semitransparente
	Color(0.5, 1.0, 0.0, 0.5),   # verde-lima semitransparente
	Color(0.2, 1.0, 0.5, 0.5),   # verde-agua semitransparente
	Color(1.0, 1.0, 0.0, 0.5),   # amarillo semitransparente
	Color(0.2, 0.2, 1.0, 0.5),   # azul celeste semitransparente
	Color(0.0, 1.0, 1.0, 0.5)    # cian semitransparente
]


var colores2 = [Color(1.0, 0.0, 0.6, 0.6), Color(0.9, 0.1, 0.7, 0.6),    
Color(0.7, 0.0, 1.0, 0.6), Color(0.8, 0.2, 1.0, 0.6), 
Color(1.0, 0.5, 1.0, 0.6), Color(0.8, 0.0, 0.6, 0.6),  
Color(0.7, 0.3, 0.9, 0.6), Color(1.0, 0.2, 0.8, 0.6)]

func _ready() -> void:
	# Visualizado inicialmente como sólido con caras de distinto color
	octaedro.mesh = modo.malla_solido(caras, colores, material)
	octaedro.material_override = material
	add_child(octaedro)
	
	# Variables de la esfera 
	var esfera_mesh = SphereMesh.new()
	esfera_mesh.radius = radio_esfera
	esfera_mesh.height = altura_esfera
	
	# Materiales de la esfera
	material_esfera.vertex_color_use_as_albedo = true;
	material_esfera.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	material_esfera.albedo_color = Color(0.7, 0.85, 1.0, 0.18)
	
	# Brillo
	material_esfera.roughness = 0.1        # Difuso
	material_esfera.metallic = 0.2         # Reflejo metalico
	material_esfera.specular = 0.9         # Reflejo de luz
	material_esfera.clearcoat = 0.6        # Capa brillante
	material_esfera.clearcoat_roughness = 0.2  # Suavidad del brillo
	
	# Iluminaci
	material_esfera.cull_mode = BaseMaterial3D.CULL_DISABLED

	# Iluminación por píxel: da sensación de gradiente natural
	material_esfera.shading_mode = BaseMaterial3D.SHADING_MODE_PER_PIXEL
	
	esfera.mesh = esfera_mesh
	esfera.material_override = material_esfera
	esfera.visible = false  # la ocultamos al inicio
	add_child(esfera)
	
	
func _input(event):
	# se cambia el material y se restablece la malla,
	# lo que permite cambiar el modo de visualización al ejecutar
	var nuevo_material = StandardMaterial3D.new()
	if event is InputEventKey and event.pressed:
		match event.keycode:
			KEY_1:
				octaedro.mesh = modo.malla_solido(caras, colores, nuevo_material)
				octaedro.material_override = nuevo_material
				esfera.visible = false
			KEY_2:
				octaedro.mesh = modo.malla_iluminacion(caras, colores2, nuevo_material)
				octaedro.material_override = nuevo_material
				esfera.visible = false
			KEY_3:
				esfera.visible = true
				octaedro.visible = true
