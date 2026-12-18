shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;
uniform float threshold : hint_range(0.0, 1.0) = 0.5;

void fragment() {
    vec4 text_tex = texture(TEXTURE, UV);
    vec3 bg_color = textureLod(screen_texture, SCREEN_UV, 0.0).rgb;
    
    // Calculate perceived brightness (luminance) of the background
    float luminance = dot(bg_color, vec3(0.2126, 0.7152, 0.0722));
    
    // Pick black on bright backgrounds, white on dark backgrounds
    vec3 final_color = (luminance > threshold) ? vec3(0.0) : vec3(1.0);
    
    COLOR = vec4(final_color, text_tex.a * COLOR.a);
}
