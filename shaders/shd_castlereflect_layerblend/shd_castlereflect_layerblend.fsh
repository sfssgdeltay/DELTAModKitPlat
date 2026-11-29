//
// Takes the tile surface and object surface for castle reflection. Blends them so that pixels where objects are drawn don't draw tiles.
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform vec4 u_object_surface_uvs;
uniform vec4 u_tile_surface_uvs;
uniform vec4 u_mask_surface_uvs;
uniform vec4 u_bounds;
uniform sampler2D u_object_surface;
uniform sampler2D u_mask_surface;
uniform float shadowheight;
uniform float pos_y;
void main()
{
	//vec4 col = texture2D( gm_BaseTexture, uvs.xy + v_vTexcoord.xy * uvs.zw );
	vec4 tilesurf = texture2D( gm_BaseTexture,
		u_tile_surface_uvs.xy + v_vTexcoord.xy * u_tile_surface_uvs.zw);
	vec2 rangex = (gl_FragCoord.xy/vec2(640.0, 480.0));
	vec4 objsurf = texture2D( u_object_surface,  u_object_surface_uvs.xy + u_object_surface_uvs.zw * rangex); //pos + range * v_vTexcoord.xy);
	float anycol = 1.0-objsurf.a * 99999999.0;
	gl_FragColor = tilesurf * v_vColour.a;
	gl_FragColor.rgb *= vec3(anycol,anycol,anycol);
	gl_FragColor.r = max(0.0, gl_FragColor.r);
	gl_FragColor.g = max(0.0, gl_FragColor.g);
	gl_FragColor.b = max(0.0, gl_FragColor.b);
    gl_FragColor += objsurf * v_vColour.a;
	
	rangex.xy *= u_bounds.zw;
	rangex.xy += u_bounds.xy;
	vec4 masksurf = texture2D( u_mask_surface, u_mask_surface_uvs.xy + u_mask_surface_uvs.zw * rangex.xy);
	gl_FragColor *= (1.0-masksurf.a);
	//gl_FragColor.rg = u_mask_surface_uvs.xy + u_mask_surface_uvs.zw * rangex.xy;
	//gl_FragColor.b = 0.0;
	//gl_FragColor.a = 0.5;
	//gl_FragColor.r = u_object_surface_uvs.x + range.x * v_vTexcoord.x;
	//gl_FragColor.g = u_object_surface_uvs.y + range.y * v_vTexcoord.y;
	//gl_FragColor = uvs;
}