//
// Simple passthrough fragment shader
//
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
const float PI = 3.141592;
//Pattern Degree
uniform float iPatternAngle;
//Tile Pattern Count
uniform float iPatternCount;
//Hologram Degree
uniform float iHoloAngle;
uniform float iAlpha;
uniform vec3 iTime;
vec3 hsv2rgb(vec3 c)
{
    vec4 K = vec4(1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0);
    vec3 p = abs(fract(c.xxx + K.xyz) * 6.0 - K.www);
    return c.z * mix(K.xxx, clamp(p - K.xxx, 0.0, 1.0), c.y);
}
vec3 rgb2hsv(vec3 c)
{
    vec4 K = vec4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
    vec4 p = mix(vec4(c.bg, K.wz), vec4(c.gb, K.xy), step(c.b, c.g));
    vec4 q = mix(vec4(p.xyw, c.r), vec4(c.r, p.yzx), step(p.x, c.r));
    float d = q.x - min(q.w, q.y);
    float e = 0.0001;
    return vec3(abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
}
void main()
{
    vec2 uv = gl_FragCoord.xy * 0.002;
    //Tile Pattern
    uv *= iPatternCount;
    //Pattern Rotation
    float angleRadian = radians(iPatternAngle);
    float angleCos = cos(angleRadian);
    float angleSin = sin(angleRadian);
    uv = mat2(angleCos, -angleSin, angleSin, angleCos) * uv;
    float hologramAngle = radians(iHoloAngle);
    
    //Hologram
    uv = fract(uv + 0.5) - 0.5;
    float value = (atan(uv.y,uv.x) + hologramAngle) / PI;
    value = abs( fract(value) * 2.0 - 1.0);
	
	vec3 valuevec = vec3(1,1,1);
	valuevec = rgb2hsv(valuevec);
	valuevec.r = 0.5 + fract((iTime.x + (gl_FragCoord.x + gl_FragCoord.y) * 0.01) * 0.5);
	valuevec.g = 1.0;
	valuevec.b *= 3.7;
	valuevec = hsv2rgb(valuevec);
    gl_FragColor = vec4(valuevec.r,valuevec.g,valuevec.b,v_vColour.a) * value * iAlpha * texture2D( gm_BaseTexture, v_vTexcoord ).a;
}