//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform vec4 shadowCol;
void main()
{
    gl_FragColor = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord );
	gl_FragColor.rgb = shadowCol.rgb;
	if (gl_FragColor.a > 0.0) gl_FragColor.a = min(shadowCol.a, gl_FragColor.a); 
}