shader_type canvas_item;

uniform float bob_height : hint_range(0.0, 30.0) = 6.0;
uniform float bob_speed : hint_range(0.0, 10.0) = 2.5;
uniform float tilt_amount : hint_range(0.0, 20.0) = 5.0;

void vertex() {
	float wave = sin(TIME * bob_speed);
	float sway = cos(TIME * bob_speed * 0.7);
	
	// Vertical hover
	VERTEX.y += wave * bob_height;
	
	// Perspective tilt: push corners inward/outward based on UV coordinates
	// (UV.x - 0.5) is negative on the left, positive on the right
	// (UV.y - 0.5) is negative at the top, positive at the bottom
	VERTEX.x += (UV.y - 0.5) * sway * tilt_amount;
	VERTEX.y += (UV.x - 0.5) * wave * (tilt_amount * 0.5);
}
