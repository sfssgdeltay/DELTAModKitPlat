// Ported from DELTARUNE Ch5 scripts\liveshaderupdate.
// Development hook for live shader editing. Kept for completeness so that
// shader_replace_simple() resolves; it is only invoked by the live-edit tooling.

function shader_replace_simple(_shader_index, _vertex_hlsl_code, _pixel_hlsl_code)
{
    // Live shader source replacement is a Ch5 development feature and has no effect here.
}

live_shader_updated = function(_arg0, _arg1, _arg2)
{
    shader_replace_simple(shader_index, vertex_hlsl_code, pixel_hlsl_code);
    show_debug_message_concat("updating shader....");
};
