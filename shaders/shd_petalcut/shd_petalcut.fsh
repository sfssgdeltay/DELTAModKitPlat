#ifdef GL_NV_desktop_lowp_mediump
	precision highp float; 
	precision highp int;
#endif
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform vec2 lineBottom;
uniform vec2 lineTop;
float isLeft(vec2 bot, vec2 top, vec2 point)
{
	return (top.x - bot.x) * (point.y - bot.y) - (top.y - bot.y) * (point.x - bot.x);
}
void main()
{
	//vec4 colour = vec4(0.0,0.0,0.0,0.0);
	vec4 colour = texture2D( gm_BaseTexture, v_vTexcoord );
	float leftAmt = isLeft(lineBottom,lineTop,gl_FragCoord.xy);
	if (leftAmt > 0.0)
	{
		//colour = texture2D( gm_BaseTexture, v_vTexcoord );
		//colour.r = 1.0;
		colour.a *= 0.0;//1.0 - leftAmt/60000.0;
	}
    gl_FragColor = v_vColour * colour;
}