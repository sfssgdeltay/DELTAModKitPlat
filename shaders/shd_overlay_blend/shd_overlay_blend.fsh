//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
void main()
{
	vec4 baseColor = texture2D( gm_BaseTexture, v_vTexcoord );
	baseColor.a = baseColor.a * v_vColour.a;
	
	if (baseColor.r <= 0.5)
		baseColor.r = 2.0*baseColor.r*v_vColour.r;
	else
		baseColor.r = 1.0-2.0*(1.0-baseColor.r)*(1.0-v_vColour.r);
		
	if (baseColor.b <= 0.5)
		baseColor.b = 2.0*baseColor.b*v_vColour.b;
	else
		baseColor.b = 1.0-2.0*(1.0-baseColor.b)*(1.0-v_vColour.b);
		
	if (baseColor.g <= 0.5)
		baseColor.g = 2.0*baseColor.g*v_vColour.g;
	else
		baseColor.g = 1.0-2.0*(1.0-baseColor.g)*(1.0-v_vColour.g);
		
	gl_FragColor = baseColor;
	//gl_FragColor = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord );
}