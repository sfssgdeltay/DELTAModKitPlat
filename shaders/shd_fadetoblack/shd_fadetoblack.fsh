//
// Used by platformer mode depth fade
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform float starty;
uniform float endy;
uniform float starta;
uniform float enda;
uniform float fadeamount;
uniform vec4 col;
void main()
{
    gl_FragColor = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord );
	float fadedcolor = mix(starty, endy, v_vTexcoord.y);
	gl_FragColor.rgb *= mix(vec3(1.0, 1.0, 1.0), col.rgb, (1.0-fadedcolor) * fadeamount);
	gl_FragColor.a *= mix(starta, enda, fadeamount * v_vTexcoord.y);
}