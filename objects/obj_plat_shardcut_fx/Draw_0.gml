// Port of chapter3 obj_roaringknight_splitslash/Draw_0, with the wind-up bar toned down.
//
// The original draws the wind-up as an additive dark-red bar, then swaps to the slash sprite.
// Here there is no wind-up at all, so the bar never has time to build -- it is drawn as a
// thin dark line with a red rim on top of the slash instead, reading as the seam the blade
// cut rather than as an approaching attack.

if (slash)
{
    gpu_set_blendmode(bm_add);
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
    gpu_set_blendmode(bm_normal);
}

// --- The cut line ------------------------------------------------------------------
// A near-black core with a red rim either side of it. Both are drawn as sprites stretched
// along the same axis, centred by the half-size offsets (spr_pxwhite is 1x1 with its origin
// at the top-left, unlike chap3's spr_pxwhite10_center).
//
// How far the line has opened up. No wind-up, so this is driven straight off the slash
// animation instead of a timer ramp.
var _open = slash ? scr_ease_out(clamp01(timer / 8), 3) : 0;
var _spin = ((_open * 15) - 15) * flip;

if (_open > 0)
{
    var _length = _open * 180;
    var _thin   = lerp(3.0, 0, _open);     // core line thickness
    var _rim    = lerp(7.0, 0, _open);     // red outline thickness
    var _ang    = _spin + image_angle + angleoffset;

    // Red rim: additive, so it glows out past the dark core.
    gpu_set_blendmode(bm_add);
    var _rox = _length * 0.5;
    var _roy = _rim    * 0.5;
    draw_sprite_ext(spr_pxwhite, 0, x - _rox, y - _roy, _length, _rim, _ang, c_red, 0.9);

    // Dark core on top: normal blending, otherwise additive would make black a no-op.
    gpu_set_blendmode(bm_normal);
    var _cox = _length * 0.5;
    var _coy = _thin   * 0.5;
    draw_sprite_ext(spr_pxwhite, 0, x - _cox, y - _coy, _length, _thin, _ang, c_black, 1);
}

gpu_set_blendmode(bm_normal);
