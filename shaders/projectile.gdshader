shader_type spatial;
render_mode blend_add, unshaded, cull_disabled; 
// blend_add makes it glow like fire/energy. unshaded ignores world shadows.

uniform vec4 core_color : source_color = vec4(0.0, 0.8, 1.0, 1.0); // Cyan
uniform float pulse_speed = 8.0;
uniform float glow_intensity = 3.0;

void fragment() {
	// 1. Create a "Fresnel" rim effect so the edges look softer than the core
	float rim = 1.0 - dot(NORMAL, VIEW);
	rim = smoothstep(0.0, 1.0, rim);
	
	// 2. Make it throb/pulse over time
	float pulse = (sin(TIME * pulse_speed) + 1.0) * 0.5;
	
	// 3. Combine it all into pure magic
	ALBEDO = core_color.rgb;
	ALPHA = (rim + 0.5) * core_color.a;
	EMISSION = core_color.rgb * (rim + (pulse * 0.5)) * glow_intensity;
}