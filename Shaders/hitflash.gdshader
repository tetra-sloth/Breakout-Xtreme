shader_type canvas_item;

uniform vec4 hitflash_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform bool hitflash_on = false;

void fragment() {
	vec4 sprite_color = texture(TEXTURE, UV);
	vec3 final_rgb = hitflash_on ? hitflash_color.rgb : sprite_color.rgb;
	COLOR = vec4(final_rgb, sprite_color.a);
}
