shader_type spatial;

/** Albedo color of the object before lightning is applied */
uniform vec3 base_color : source_color = vec3(1.0f);

uniform sampler2D base_texture : source_color, filter_linear;

uniform float rotation_radians : hint_range(0.0f, 2.0f * PI) = 0.0f;
uniform vec2 rotation_center = vec2(0.5f, 0.5f);

void fragment() {
	float s = sin(rotation_radians);
	float c = cos(rotation_radians);
	mat2 rotation_matrix = mat2(vec2(c, -s), vec2(s, c));
	vec2 rotated_uv = rotation_matrix * (UV - rotation_center) + rotation_center;
	
	vec4 col = texture(base_texture, rotated_uv);
	ALBEDO = base_color * col.rgb;
}
