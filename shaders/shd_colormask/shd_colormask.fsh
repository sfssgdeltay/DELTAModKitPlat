//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform vec2 color_uv;
void main()
{
    gl_FragColor.a = texture2D( gm_BaseTexture, v_vTexcoord ).a * v_vColour.a;
	gl_FragColor.rgb = v_vColour.rgb * texture2D( gm_BaseTexture, color_uv ).rgb;
}