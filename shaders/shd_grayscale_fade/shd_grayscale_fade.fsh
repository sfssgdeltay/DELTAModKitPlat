//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform float fade;
void main()
{
	gl_FragColor = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord );
	
	float Color_r = gl_FragColor.r;
	float Color_g = gl_FragColor.g;
	float Color_b = gl_FragColor.b;
	
    //float Color = (gl_FragColor.r + gl_FragColor.g + gl_FragColor.b) * 0.33;
	float Color = (gl_FragColor.r*0.21 + gl_FragColor.g*0.72 + gl_FragColor.b*0.07);
    
    gl_FragColor.r = (Color * (1.0-fade)) + (Color_r * fade);
    gl_FragColor.g = (Color * (1.0-fade)) + (Color_g * fade);
    gl_FragColor.b = (Color * (1.0-fade)) + (Color_b * fade);
}