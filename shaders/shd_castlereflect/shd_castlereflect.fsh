//
// Applies a gradient to a sprite being drawn. Area underneath drawn sprite is erased.
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform vec4 uvs;
uniform float shadowheight;
uniform float pos_y;
void main()
{
	//vec4 col = texture2D( gm_BaseTexture, uvs.xy + v_vTexcoord.xy * uvs.zw );
	vec4 col = texture2D( gm_BaseTexture, v_vTexcoord.xy);
	float anycol = col.a * 99999999.0;
	gl_FragColor.rgb *= vec3(anycol,anycol,anycol);
	col.a = 0.6 * mix(col.a, 0.0, clamp((gl_FragCoord.y - pos_y)/shadowheight * 2.0, 0.65, 1.0));
    gl_FragColor.rgb = v_vColour.rgb * col.rgb * col.a;
    gl_FragColor.a = anycol;
	//gl_FragColor = uvs;
}