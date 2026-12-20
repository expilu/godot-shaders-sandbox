shader_type spatial;

/** Albedo color of the object before lightning is applied */
uniform vec3 base_color : source_color = vec3(1.0f);

void fragment() {
	ALBEDO = base_color;
}
