shader_type canvas_item;

// Floating & tilt settings
uniform float bob_height : hint_range(0.0, 30.0) = 6.0;
uniform float bob_speed : hint_range(0.0, 10.0) = 2.5;
uniform float tilt_amount : hint_range(0.0, 20.0) = 5.0;

// Shadow settings
uniform vec4 shadow_color : source_color = vec4(0.0, 0.0, 0.0, 0.45);
uniform vec2 shadow_offset = vec2(12.0, 16.0); // In pixels
uniform bool dynamic_shadow_height = true; // Shrinks/fades shadow as sprite bobs higher

varying vec2 scaled_uv;

void vertex() {
	float wave = sin(TIME * bob_speed);
	float sway = cos(TIME * bob_speed * 0.7);
	
	// 1. Expand the canvas bounds to make room for the shadow without clipping
	vec2 pad_uv = abs(shadow_offset) * TEXTURE_PIXEL_SIZE * 2.0;
	vec2 scale = 1.0 + pad_uv;
	VERTEX *= scale;
	scaled_uv = UV * scale - (pad_uv * 0.5);
	
	// 2. Vertical hover
	VERTEX.y += wave * bob_height;
	
	// 3. Perspective tilt
	VERTEX.x += (UV.y - 0.5) * sway * tilt_amount;
	VERTEX.y += (UV.x - 0.5) * wave * (tilt_amount * 0.5);
}

vec4 sample_clamped(sampler2D tex, vec2 uv) {
	if (uv.x < 0.0 || uv.x > 1.0 || uv.y < 0.0 || uv.y > 1.0) {
		return vec4(0.0);
	}
	return texture(tex, uv);
}

void fragment() {
	float wave = sin(TIME * bob_speed);
	
	// Optional: push shadow slightly further down when the object floats higher
	vec2 current_offset = shadow_offset;
	if (dynamic_shadow_height) {
		current_offset.y -= wave * (bob_height * 0.5);
	}
	
	vec2 shadow_uv = scaled_uv - (current_offset * TEXTURE_PIXEL_SIZE);
	
	vec4 main_tex = sample_clamped(TEXTURE, scaled_uv);
	float shadow_alpha = sample_clamped(TEXTURE, shadow_uv).a * shadow_color.a;
	
	// Fade shadow slightly as the object rises
	if (dynamic_shadow_height) {
		shadow_alpha *= clamp(1.0 + (wave * 0.15), 0.2, 1.0);
	}
	
	vec4 shadow = vec4(shadow_color.rgb, shadow_alpha);
	
	// Composite main sprite over the shadow
	COLOR = mix(shadow, main_tex, main_tex.a);
}
