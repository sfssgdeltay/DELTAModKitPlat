//
// Simple passthrough fragment shader
//
#ifdef GL_NV_desktop_lowp_mediump
	precision highp float; 
	precision highp int;
#endif
#define PI 3.1415926535897932384626433832795
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform float rotation;
uniform float height;
//uniform float blur;
uniform float scale;
uniform vec2 texel;
uniform int face; //if frontface
//uniform int zbuffer;
uniform vec3 blendCol;
void main()
{
	vec2 coord = v_vTexcoord;
	vec4 col = v_vColour;
	
	float uu = (coord.x*2.0-1.0)*scale; //remap from (w/e to w/e) to (-1 to 1)
	float cosine = acos(-uu)/PI;
	coord.x = mod(cosine/2.0-0.5+rotation,1.0);
	coord.y = mod(coord.y-height,1.0);
	
	float blend = 1.0-abs(cosine-0.5);
	blend = floor(blend*20.0)/20.0;
	
	/*if (blur != 0.0)
	{
		float dir = mod(coord.y*texel.y,2.0)-2.0;
		if (dir >= 0.0) dir = 2.0*blur;
		else dir = -2.0*blur;
		coord.x = coord.x+(1.0/texel.x)*dir;
	}*/
	
	/*if (zbuffer == 1)
	{
		col.a = texture2D( gm_BaseTexture, coord ).a;
		gl_FragColor = col;
	}
	else
	{*/
		vec4 albedo = col * texture2D( gm_BaseTexture, coord );
		float tx = 1.0/texel.x;
		//float offset = 14.0;
		float off = acos(-((coord.x+tx)*2.0-1.0)*scale)/PI;
		
		if (albedo.a == 0.0) //if we're on the edges where the pixels are too thin to draw, we check the adjacent pixels.
		{
			if (abs(uu) >= 0.985)//+tx*10.0)
			{
				//float ublend = (uu > 0.0) ? 1.0 : -1.0;
				float uoff = (uu > 0.0) ? 0.0 : -0.5;
				tx = (uu > 0.0) ? -tx : tx;
			
				//this is SO inefficient and i'm sure there's a better way
				vec4 albA = texture2D(gm_BaseTexture,vec2(mod(rotation+uoff+tx*2.0,1.0),coord.y));
				vec4 albB = texture2D(gm_BaseTexture,vec2(mod(rotation+uoff,1.0),coord.y));
				vec4 albC = texture2D(gm_BaseTexture,vec2(mod(rotation+uoff+tx*1.0,1.0),coord.y));
				vec4 albD = texture2D(gm_BaseTexture,vec2(mod(rotation+uoff+tx*2.0,1.0),coord.y));
				vec4 albE = texture2D(gm_BaseTexture,vec2(mod(rotation+uoff+tx*4.0,1.0),coord.y));
				vec4 albF = texture2D(gm_BaseTexture,vec2(mod(rotation+uoff+tx*6.0,1.0),coord.y));
				
				float mixer = (face == 1) ? albB.a : albA.a;
				albedo = mix(albA,albB,mixer);
				mixer = (face == 1) ? albC.a : albedo.a;
				albedo = mix(albedo,albC,mixer);
				mixer = (face == 1) ? albD.a : albedo.a;
				albedo = mix(albedo,albD,mixer);
				mixer = (face == 1) ? albE.a : albedo.a;
				albedo = mix(albedo,albE,mixer);
				mixer = (face == 1) ? albF.a : albedo.a;
				albedo = col*mix(albedo,albF,mixer);
				//mixer = (face == 1) ? albB.a : albA.a;
				//cosine = acos(-uu)/PI;
				//coord.x = mod(cosine/2.0-0.5+rotation,1.0);
				//albedo = col * texture2D( gm_BaseTexture, coord );
				//albedo = col * texture2D(gm_BaseTexture,vec2(mod(rotation-0.5,1.0),coord.y));
				//albedo = vec4(1.0,0.0,0.0,albedo.a);
				/*albedo = col * texture2D( gm_BaseTexture, coord + off*0.75);
				if (albedo.a == 0.0)
				{
					albedo = col * texture2D( gm_BaseTexture, coord + off*0.5);
					if (albedo.a == 0.0)
					{
						albedo = col * texture2D( gm_BaseTexture, coord + off/4.0);
					}
				}*/
			}
		
			/*if (uu >= 0.985)//-tx*10.0)
			{
				uu = 1.0;
				vec4 albA = texture2D(gm_BaseTexture,vec2(mod(rotation+tx*2.0,1.0),coord.y));
				vec4 albB = texture2D(gm_BaseTexture,vec2(mod(rotation,1.0),coord.y));
				vec4 albC = texture2D(gm_BaseTexture,vec2(mod(rotation-tx*1.0,1.0),coord.y));
				vec4 albD = texture2D(gm_BaseTexture,vec2(mod(rotation-tx*2.0,1.0),coord.y));
				vec4 albE = texture2D(gm_BaseTexture,vec2(mod(rotation-tx*4.0,1.0),coord.y));
				vec4 albF = texture2D(gm_BaseTexture,vec2(mod(rotation-tx*6.0,1.0),coord.y));
				float mixer = (face == 1) ? albB.a : albA.a;
				albedo =  mix(albA,albB,mixer);
				mixer = (face == 1) ? albC.a : albedo.a;
				albedo =  mix(albedo,albC,mixer);
				mixer = (face == 1) ? albD.a : albedo.a;
				albedo = mix(albedo,albD,mixer);
				mixer = (face == 1) ? albE.a : albedo.a;
				albedo = mix(albedo,albE,mixer);
				mixer = (face == 1) ? albF.a : albedo.a;
				albedo = col * mix(albedo,albF,mixer);
				//albedo = vec4(0.0,0.0,1.0,albedo.a);
				/*albedo = col * texture2D( gm_BaseTexture, coord - off*0.75);
				if (albedo.a == 0.0)
				{
					albedo = col * texture2D( gm_BaseTexture, coord - off/2.0);
					if (albedo.a == 0.0)
					{
						albedo = col * texture2D( gm_BaseTexture, coord - off/4.0);
					}
				}*/
			//}*/
		}
		
		float color_blend = pow(abs(uu),3.0)/2.0; 
		color_blend = floor(color_blend*10.0)/10.0;
		//vec3 baseColor = mix(vec3(0.0,0.0,0.0),albedo.rgb,face);
		//albedo.rgb = mix(baseColor,blendCol,color_blend);
		//albedo.rgb = mix(blendCol,albedo.rgb,blend);
		
		albedo.rgb = mix(albedo.rgb,blendCol,color_blend);
			
		if (face < 1) //if it's a backface
		{
			//albedo.rgb = mix(vec3(0.0,0.0,0.0),blendCol,color_blend);
			color_blend = mix(color_blend*2.0,1.0,abs(uu)); 
			albedo.r = albedo.r * color_blend;
			albedo.g = albedo.g * color_blend;
			albedo.b = albedo.b * color_blend;
		}
		gl_FragColor = albedo;
	//}
}