// Ported/patched for DELTARUNE Ch5 Platform Mode.
//
// These two helpers are referenced by Ch5 objects but have no definition anywhere in
// the Ch5 decompile (the compiler had inlined them). They are provided here as minimal
// stand-ins so the project links and runs; both are inert no-ops in this context.

/// scr_board_marker(x, y, sprite) - Ch5 boards a marker sprite at a position.
/// obj_jump_to_point used it only to record a destination visual.
function scr_board_marker(_x, _y, _sprite)
{
    var _m = instance_create_depth(_x, _y, depth, obj_marker);
    _m.sprite_index = _sprite;
    return _m;
}

/// scr_getmethodbykey(key) - maps a text key to a method.
/// obj_npc_room used it to resolve CUSTOM_TEXT; returning undefined keeps the
/// caller's existing fallback path intact.
function scr_getmethodbykey(_key)
{
    return undefined;
}
