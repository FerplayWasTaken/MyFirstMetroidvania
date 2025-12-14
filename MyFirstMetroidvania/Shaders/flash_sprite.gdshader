shader_type canvas_item;

uniform float White_Out : hint_range(0.0, 1.0) = 0.0; // 0 = normal, 1 = white

void fragment() {
    vec4 tex_color = texture(TEXTURE, UV);
    vec3 white_color = vec3(1.0);

    // Mix between texture color and white based on White_Out
    vec3 final_color = mix(tex_color.rgb, white_color, White_Out);

    COLOR = vec4(final_color, tex_color.a);
}
