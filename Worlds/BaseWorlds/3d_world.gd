extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var scenes:Dictionary[String, Resource] = {
		"A.1: vector field": load("res://Worlds/1_vector_fields/1_2_custom_functions.tscn"),
		"A.2: parametric curve": load("res://Worlds/3_parametric_equations/3_3_parametric_curve_input.tscn"),
		"A.3: parametric surface": load("res://Worlds/3_parametric_equations/3_4_custom_parametric_surface.tscn"),
		"B.1: electric field": load("res://Worlds/5_electric_charge/5_3_a_test_charge_with_some_charges.tscn"),
		"B.2: arbitrary line charges": load("res://Worlds/5_electric_charge/5_4_arbitrary_charge_distributions.tscn"),
		"B.3: gauss's law verification": load("res://Worlds/6_gauss_law/6_1_verifying_gauss_law.tscn"),
		"B.4: flux calculations on arbitrary surfaces": load("res://Worlds/6_gauss_law/6_2_gauss_law_arbitrary_surfaces.tscn"),
		"B.5: flux calculations on arbitrary surfaces given tangent vectors": load("res://Worlds/6_gauss_law/6_3_gauss_law_arbitrary_surfaces_analytical_derivatives.tscn"),
		"C.1: magnetic field of an arbitrary line current": load("res://Worlds/7_magnetic_fields/7_1_magnetic_field_of_current.tscn"),
	}
	var scene_index = scenes.keys().find("A.1: vector field")
	$SceneSwitcher.init(scenes, scene_index)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
