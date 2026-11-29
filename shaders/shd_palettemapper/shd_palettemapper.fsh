//
// Simple passthrough fragment shader
//
//Switch shader safety
#define margin 2.0/255.0
#ifdef GL_NV_desktop_lowp_mediump
	precision highp float; 
	precision highp int;
#endif
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform sampler2D iPalette;
uniform float paletteIdx;
uniform float paletteWidth;
uniform float paletteHeight;
uniform vec4 iUVs;
uniform float iBlend;
void main()
{
	vec4 c = texture2D( gm_BaseTexture, v_vTexcoord );
	if (c.a < 0.01) discard;	//if no alpha, don't do shader?
	vec2 pos = vec2(iUVs.x, iUVs.y);
	vec2 range = vec2(iUVs.z - iUVs.x, iUVs.w - iUVs.y);
	vec3 cdark = vec3(0.0);
	float dist;
	vec4 c2;
	vec2 posA;
	vec2 posB;
	for (float i = 0.0; i < paletteHeight; i++) {
		posA = vec2(0.0/paletteWidth, (i+0.5) / paletteHeight) * range;
		dist = distance(c.rgb, c2.rgb);
		c2 = texture2D(iPalette, pos + posA);
		if (abs(c.r - c2.r) < margin && abs(c.g - c2.g) < margin && abs(c.b - c2.b) < margin) {
			posA = vec2(paletteIdx/paletteWidth, (i+0.5) / paletteHeight) * range;
			posB = vec2(1.5/paletteWidth, (i+0.5) / paletteHeight) * range;
			cdark.rgb = texture2D(iPalette, pos + posB).rgb;
			c.rgb = texture2D(iPalette, pos + posA).rgb;
			break;
		}
	}
	c.rgb = mix(cdark.rgb, c.rgb, iBlend);
    gl_FragColor = v_vColour * c;
}