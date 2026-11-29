//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
void main()
{
	
	vec4 baseColor = texture2D( gm_BaseTexture, v_vTexcoord );
	float alpha = max(baseColor.a - 1.0 + v_vColour.a, 0.0);
    baseColor = v_vColour * baseColor;
	baseColor.a = alpha;
	gl_FragColor = baseColor;
	//gl_FragColor = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord );
}