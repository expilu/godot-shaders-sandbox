shader_type spatial;

/** Albedo color of the object before lightning is applied */
uniform vec3 base_color : source_color = vec3(1.0f);

uniform sampler2D base_texture : source_color, filter_linear;

void fragment() {
	vec4 col = texture(base_texture, UV);
	ALBEDO = base_color * col.rgb;
}
