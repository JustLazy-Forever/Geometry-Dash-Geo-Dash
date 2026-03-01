shader_type canvas_item;

uniform vec4 fill_color : source_color = vec4(0.0, 0.0, 0.0, 1.0);
uniform vec4 outline_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float outline_width = 2.0;

void fragment() {
    vec4 col = COLOR; // Use vertex color instead
    
    // Check neighboring pixels
    float left = texture(TEXTURE, UV + vec2(-outline_width, 0.0) * TEXTURE_PIXEL_SIZE).a;
    float right = texture(TEXTURE, UV + vec2(outline_width, 0.0) * TEXTURE_PIXEL_SIZE).a;
    float up = texture(TEXTURE, UV + vec2(0.0, -outline_width) * TEXTURE_PIXEL_SIZE).a;
    float down = texture(TEXTURE, UV + vec2(0.0, outline_width) * TEXTURE_PIXEL_SIZE).a;
    
    float outline = max(max(left, right), max(up, down));
    
    if (col.a < 0.1 && outline > 0.1) {
        COLOR = outline_color;
    } else {
        COLOR = fill_color;
    }
}