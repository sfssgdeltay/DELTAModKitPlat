//Switch shader safety
#ifdef GL_NV_desktop_lowp_mediump
	precision highp float; 
	precision highp int;
#endif
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
varying vec2 v_vPosition;
uniform sampler2D scroll_tex;
uniform float time;
uniform vec2 speed;
uniform vec4 uvs; // uvs for the scroll texture on its texture page
void main()
{
	float tm = floor(time);
	vec2 _xy = vec2(mod(floor(v_vPosition.x + tm * speed.x),32.0)/32.0, mod(floor(v_vPosition.y + tm * speed.y),32.0)/32.0);
	vec4 baseCol = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord ); 
	float _rgb = (baseCol.r + baseCol.g + baseCol.b) / 3.0;
	gl_FragColor.rgb = (texture2D(scroll_tex, _xy * uvs.zw + uvs.xy).rgb) * (_rgb);
	gl_FragColor.a = baseCol.a;
}