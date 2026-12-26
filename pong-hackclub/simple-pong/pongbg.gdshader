shader_type canvas_item;

uniform vec4 border_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float border_width : hint_range(0.0, 20.0) = 2.0;

void fragment() {
	vec2 px = TEXTURE_PIXEL_SIZE * border_width;
	bool is_border = UV.x < px.x || UV.x > 1.0 - px.x || UV.y < px.y || UV.y > 1.0 - px.y;
	
	vec4 tex = texture(TEXTURE, UV);
	COLOR = is_border ? border_color : tex;
}

