function scr_make_ripple(x, y, lifetime = 60, color = c_white, radiusmax = 160, radiusstart = 1, thickness = 15, rippledepth = 1999000, hspeed = 0, vspeed = 0, friction = 0.1, curveid = 0, ratio_y = 1, blendmode = bm_normal, banding = 0, fading = true){
    // Ch5 macro convention: an explicitly passed undefined means "use the default".
    // GML default arguments do not apply to an explicit undefined, so normalise here.
    if (lifetime == undefined) lifetime = 60;
    if (color == undefined) color = c_white;
    if (radiusmax == undefined) radiusmax = 160;
    if (radiusstart == undefined) radiusstart = 1;
    if (thickness == undefined) thickness = 15;
    if (rippledepth == undefined) rippledepth = 1999000;
    if (hspeed == undefined) hspeed = 0;
    if (vspeed == undefined) vspeed = 0;
    if (friction == undefined) friction = 0.1;
    if (curveid == undefined) curveid = 0;
    if (ratio_y == undefined) ratio_y = 1;
    if (blendmode == undefined) blendmode = bm_normal;
    if (banding == undefined) banding = 0;
    if (fading == undefined) fading = true;

	var _ripple = noone
	var _found = false
	
	if instance_exists(obj_ripples) {
		with (obj_ripples) {
			if (depth == rippledepth) {
				_found = true
				_ripple = MakeRipple(x, y, radiusmax, radiusstart, thickness, color, hspeed, vspeed, friction, lifetime, curveid, ratio_y, blendmode, banding, fading)
				blend = blendmode
			}
		}
	}
	
	if (!_found) {
		with instance_create_depth(0, 0, rippledepth, obj_ripples) {
			_ripple = MakeRipple(x, y, radiusmax, radiusstart, thickness, color, hspeed, vspeed, friction, lifetime, curveid, ratio_y, blendmode, banding, fading)
			blend = blendmode
		}
	}
	
	return _ripple
}
