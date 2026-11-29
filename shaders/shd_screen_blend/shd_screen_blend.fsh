//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
void main()
{
	vec4 baseColor = texture2D( gm_BaseTexture, v_vTexcoord );
	float alpha = baseColor.a * v_vColour.a;
	vec4 one = vec4(1,1,1,1);
	baseColor = one - (one - baseColor) * (one - v_vColour);
	baseColor.a = alpha;
	gl_FragColor = baseColor;
	//gl_FragColor = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord );
}