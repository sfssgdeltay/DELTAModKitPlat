//
// Converts brightness to alpha. the whiter it is, the more opaque it is.
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
void main()
{
	//vec4 col = texture2D( gm_BaseTexture, uvs.xy + v_vTexcoord.xy * uvs.zw );
	vec4 col = texture2D( gm_BaseTexture, v_vTexcoord.xy);
	//float anycol = col.a * 99999999.0;
	//gl_FragColor.rgb *= vec3(anycol,anycol,anycol);
    gl_FragColor.rgb = vec3(1.0,1.0,1.0)*v_vColour.rgb;
    gl_FragColor.a = v_vColour.a*col.a*((col.r+col.g+col.b)/3.0);
	//gl_FragColor = uvs;
}