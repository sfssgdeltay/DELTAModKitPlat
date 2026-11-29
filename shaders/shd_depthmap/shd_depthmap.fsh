//
// Simple passthrough fragment shader
//
#ifdef GL_NV_desktop_lowp_mediump
	precision highp float; 
	precision highp int;
#endif
#define PI 3.1415926535897932384626433832795
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform float top;
uniform float thickness;
uniform float modifier;
void main()
{
	vec4 col = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord );
	float comp = col.a * modifier;
	if (comp < top)
		col.a = min(col.a,0.0);
	
	if (col.r+col.g+col.b == 0.0)
		col.a = 0.0;
	col.a = min(1.0,ceil(col.a-.01));
	
	gl_FragColor = col;
}