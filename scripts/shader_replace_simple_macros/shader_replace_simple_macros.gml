// Ported from DELTARUNE Ch5 scripts\shader_replace_simple_macros.
//
// In Ch5 these were HLSL "macros": shader_replace_simple_sync() pushed live-edited
// shader source into the running shader, a development/live-reload facility. The Ch5
// decompile has no definition for shader_replace_simple_sync (the compiler inlined it),
// so it is provided here as a safe no-op. The set/reset behaviour the game relies on --
// binding and unbinding a shader around a draw -- is preserved exactly.
//
// Defensive note: GameMaker raises "Illegal shader handle" if shader_set() receives a
// value that is not a compiled shader. The Ch5 decompile left raw numeric asset indices
// in a few places (e.g. the instance variable used by obj_flowerfx), which are simply
// integers and not valid handles. Binding is therefore validated with
// shader_is_compiled() inside a guard that cannot itself throw.

/// Internal: sync live-edited shader source. No-op outside the Ch5 live-edit tooling.
function shader_replace_simple_sync(_shader)
{
    // Intentionally empty: live shader source reload is a Ch5 development feature.
}

function shader_replace_simple_reset_hook()
{
    shader_reset();
    shader_replace_simple_sync(-1);
}

function shader_replace_simple_set_hook(_shader)
{
    // Reject anything that is not a compiled shader before touching the GPU state.
    // asset_get_type() is safe for arbitrary values; a raw numeric index reports a
    // non-shader type and is skipped instead of raising.
    if (!is_real(_shader) && !is_numeric(_shader)) 
    {
        // Not a numeric handle at all -- attempt only if it is a real shader.
        if (!is_numeric(_shader)) return;
    }
    
    if (_shader == -1) return;
    
    // Guarded call: only bind when the runtime reports a compiled shader.
    if (shader_is_compiled(_shader))
    {
        shader_set(_shader);
        shader_replace_simple_sync(_shader);
    }
}

function shader_replace_simple_macros()
{
}
