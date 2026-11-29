//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform vec3 forceColour;
void main()
{
	vec4 col = texture2D( gm_BaseTexture, v_vTexcoord );
    gl_FragColor = v_vColour * col;
	gl_FragColor.rgb = mix(vec3(0.0,0.0,0.0), forceColour, col.a);
}