shader_type spatial;
render_mode cull_disabled, world_vertex_coords;

/** Albedo color of the object before lightning is applied */
uniform vec3 base_color : source_color = vec3(1.0f);
uniform sampler2D base_texture : source_color, filter_linear;

uniform float wave_speed : hint_range(0.0f, 5.0f) = 0.5f;
uniform float wave_height : hint_range(0.0f, 1.0f) = 0.1f;
uniform float wave_scale : hint_range(0.0f, 10.0f) = 1.0f;
uniform float wave_darkening : hint_range(0.0f, 1.0f) = 0.5f;

varying float displacement;

void vertex() {
	vec3 pos = VERTEX;
	displacement = sin((pos.x + pos.z) * wave_scale + TIME * 2.0f * PI * wave_speed) * wave_height;
	pos.y += displacement;
	
	VERTEX = pos;
}

void fragment() {
	vec4 col = texture(base_texture, UV);
	
	float tint = (displacement / wave_height + 1.0f) * 0.5f;
	tint = mix(1.0f - wave_darkening, 1.0f, tint);
	
	ALBEDO = base_color * col.rgb * tint;
}
