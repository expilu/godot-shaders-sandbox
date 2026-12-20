shader_type spatial;

/** Albedo color of the object before lightning is applied */
uniform vec3 base_color : source_color = vec3(1.0f);

uniform sampler2D base_texture : source_color, filter_linear, repeat_enable;

/** Scrolling speed of the texture */
uniform float scroll_speed : hint_range(0.0f, 5.0f) = 1.0f;

void fragment() {
	vec2 scroll_uv = UV + TIME * scroll_speed;
	vec4 col = texture(base_texture, scroll_uv);
	ALBEDO = base_color * col.rgb;
}
