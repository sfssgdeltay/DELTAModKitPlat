// Ported from DELTARUNE Ch5 scripts\scr_use_unhappy_sprites.
//
// Picks between the "happy" and "unhappy" follower sprite sets. In Ch5 this depends on
// being inside specific Chapter 5 castle rooms and on several Chapter 5 objects.
//
// This project is a modding kit: it intentionally ships only a subset of Deltarune's
// rooms and objects, so those names may not exist here. A bare room_/obj_ reference is
// resolved by GML as a compile-time asset, and a missing asset raises an error before the
// expression can run -- so every optional asset is resolved at runtime instead. Assets
// that are not present simply evaluate to false, which is the correct outcome: the
// unhappy set is only used in the Ch5 castle area.
function scr_use_unhappy_sprites()
{
    // Rooms (resolved at runtime so absent rooms are safely false).
    var _rooms = [
        "room_dw_fcastle_top_entrance",
        "room_dw_fcastle_final_save",
        "room_dw_post_flowery_battle"
    ];
    for (var i = 0; i < array_length(_rooms); i++)
    {
        var _ri = asset_get_index(_rooms[i]);
        if (_ri != -1 && room == _ri) return true;
    }
    
    // Objects that switch the follower to the unhappy set.
    var _objs = [
        "obj_dw_fcastle_seth_encounter",
        "obj_dw_fcastle_yellowblue",
        "obj_dw_fcastle_top_staircase_1",
        "obj_dw_fcastle_top_staircase_2",
        "obj_dw_fcastle_ultradash",
        "obj_dw_fcastle_green_checkpoint",
        "obj_dw_fcastle_top_ascent",
        "obj_dw_fcastle_top_challenge",
        "obj_dw_fcastle_top_descent",
        "obj_dw_dogplatforming",
        "obj_dw_fcastle_orange_gauntlet",
        "obj_dw_fcastle_flowery",
        "obj_dw_flowery_tree"
    ];
    for (var i = 0; i < array_length(_objs); i++)
    {
        var _oi = asset_get_index(_objs[i]);
        if (_oi != -1 && instance_exists(_oi)) return true;
    }
    
    return false;
}
