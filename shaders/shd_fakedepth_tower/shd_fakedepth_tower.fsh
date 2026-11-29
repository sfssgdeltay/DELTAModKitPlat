//
// Fake depth for the rotating tower
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform vec2 iExtents;
uniform float backside;
uniform float offset;
//uniform float iCenterX;
void main()
{
	float uvadjust = clamp((v_vTexcoord.x-0.5) * offset, -iExtents.x, iExtents.y);
	vec2 adjustedUV = vec2(uvadjust + 0.5, v_vTexcoord.y);
	vec4 col1 = v_vColour * texture2D( gm_BaseTexture, adjustedUV);
    float ds = col1.a;
	ds = mix(0.0, ds, 1.0-sign(abs(v_vTexcoord.x-0.5)-(iExtents.y)));
	vec4 col2 = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord);
	float dist = abs(adjustedUV.x-v_vTexcoord.x);
	vec3 darker = vec3(0.5,0.8,0.5);
	//if the normal spot has something, we use that. otherwise use the offset spot.
	gl_FragColor.rgb = mix(col1.rgb, col2.rgb, col2.a); 
	gl_FragColor.a = mix(0.0, 1.0, max(ds - 2.0 * dist, 0.0) + col2.a);
}