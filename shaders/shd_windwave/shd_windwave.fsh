//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform vec3 iWave;
uniform vec3 iWaveModifier;
void main()
{
	vec2 texshift = vec2(
		sin(iWave.x + v_vTexcoord.y * iWave.z ) * iWave.y * (sin(iWaveModifier.x) + iWaveModifier.y + iWaveModifier.z * iWave.x),
		0.0
	);
	vec4 c = texture2D( gm_BaseTexture, v_vTexcoord + texshift );
    gl_FragColor = v_vColour * c;
}