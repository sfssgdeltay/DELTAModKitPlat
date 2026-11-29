tsiner = 0;
global.tensionselect = 0;
apparent = global.tension;
current = global.tension;
change = 0;
changetimer = 15;
red = 0;
redtimer = 0;
xx = camerax();
yy = cameray();
y = yy + 40;
x = xx - 40;

// The bar is a screen-fixed HUD element, but x was only ever set once here. In a turn-based
// battle the camera does not travel, so that never showed; in Platform Mode it does, and the
// bar was left behind as the view scrolled. Drive the entrance off a camera-relative offset
// instead, and let Draw_0 pin x back to camerax() + x_rel every frame.
//
// hspeed/friction are deliberately left at 0: the original relied on GameMaker integrating
// them into x, which would fight the per-frame re-anchoring below. The slide is advanced by
// hand in Draw_0 at the same rate (13, decaying by 1 per step).
hspeed = 0;
friction = 0;
x_rel = x - xx;        // starts at -40 (just off the left edge)
x_slide = 13;          // this frame's horizontal step

// Set by Draw_0 once Platform Mode ends, so the bar slides back out instead of popping away.
plat_bar_leaving = false;
flashsiner = 0;
maxed = 0;
healthbar_surf = surface_create(96, 250);
yoffset = 0;
bluebar = 0

barcolors = []

setcolor = function(colorid) {
	try {
		barcolortype = colorid
		if global.barcolors[barcolortype % array_length(global.barcolors)] == false barcolortype = 0
		
		with global.barcolors[barcolortype % array_length(global.barcolors)] {
			other.barcolors = [
				usedtp,
				currenttp,
				glow,
				maxtp,
				backing,
				name
			]
			debug_log("***** TensionBar Color set to (" + string(colorid) + ") | " + name)
			return self
		}
	}
	catch (ex) {
		debug_log(ex)	
		return noone // FAILED.
	}
}

setcolor(global.defaultbarcolor)