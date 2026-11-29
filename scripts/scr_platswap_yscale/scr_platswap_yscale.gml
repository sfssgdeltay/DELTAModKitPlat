// Ported from DELTARUNE Ch5 scripts/scr_platswap_yscale/scr_platswap_yscale.gml
// Safe by construction: with no obj_platswap present this returns [0, 1], which yields
// the correct non-platform-mode value for callers like obj_darkcontroller's dialogue-box
// offset (array_get(...,0) == 0).
function scr_platswap_yscale()
{
    with (obj_platswap)
        return __transition_yscale;
    
    return [0, 1];
}
