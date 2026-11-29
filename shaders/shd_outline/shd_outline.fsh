///fragment shader
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform vec4 outlineColor;
uniform vec2 sprite_size;
uniform float alpha;
void main()
{
vec4 originalColor = v_vColour * texture2D( gm_BaseTexture, v_vTexcoord);
    vec4 newColor = outlineColor;
    newColor.a = 1.0;
    //Original
    newColor = originalColor;
    //Transparent
    if(originalColor.a == 0.0)
    {
        newColor = outlineColor;
        float newAlpha = 0.0;
        newAlpha = max(newAlpha, texture2D(gm_BaseTexture, v_vTexcoord + vec2(sprite_size.x, 0.0)).a);
        newAlpha = max(newAlpha, texture2D(gm_BaseTexture, v_vTexcoord + vec2(-sprite_size.x, 0.0)).a);
        newAlpha = max(newAlpha, texture2D(gm_BaseTexture, v_vTexcoord + vec2(0.0, sprite_size.y)).a);
        newAlpha = max(newAlpha, texture2D(gm_BaseTexture, v_vTexcoord + vec2(0.0, -sprite_size.y)).a);
        newAlpha = max(newAlpha, texture2D(gm_BaseTexture, v_vTexcoord + sprite_size).a);
        newAlpha = max(newAlpha, texture2D(gm_BaseTexture, v_vTexcoord + vec2(sprite_size.x, -sprite_size.y)).a);
        newAlpha = max(newAlpha, texture2D(gm_BaseTexture, v_vTexcoord + vec2(-sprite_size.x, sprite_size.y)).a);
        newAlpha = max(newAlpha, texture2D(gm_BaseTexture, v_vTexcoord + vec2(-sprite_size.x, -sprite_size.y)).a);
        newColor.a = newAlpha;
    }
    gl_FragColor = newColor;
}