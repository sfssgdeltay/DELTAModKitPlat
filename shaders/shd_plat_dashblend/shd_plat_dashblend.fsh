//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform float iTime;
void main()
{
	vec2 uv = v_vTexcoord.xy;
	uv.x -= iTime * 0.8;
    gl_FragColor += texture2D( gm_BaseTexture, fract(uv)) * 0.75;
	gl_FragColor.rgba *= gl_FragColor.r;
	uv.x -= iTime * -0.6;
    gl_FragColor += texture2D( gm_BaseTexture, fract(uv)) * 0.7;
	gl_FragColor.rgba *= gl_FragColor.r;
	uv.x -= iTime * 0.2;
    gl_FragColor += texture2D( gm_BaseTexture, fract(uv)) * 0.65;
	gl_FragColor.rgba *= gl_FragColor.r;
	gl_FragColor *= gl_FragColor * 1.3;
	gl_FragColor *= 4.0-v_vTexcoord.y * 3.0;
	gl_FragColor.rgb *= v_vColour.rgb;
	gl_FragColor.rgb *= v_vColour.a;
}