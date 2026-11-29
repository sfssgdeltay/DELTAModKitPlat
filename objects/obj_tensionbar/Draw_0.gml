// Platform Mode retires its own bar when the mode swap removes obj_plat_player. obj_plat_game
// is a room instance and survives the transition, so without this the bar lingered into RPG
// Mode and never came back cleanly. The turn-based battle's bar carries no such flag.
//
// Rather than vanishing on the spot, the bar slides back out to the left edge the same way it
// arrives, then destroys itself once it is fully off-screen. `plat_bar_leaving` latches so the
// bar does not reappear if the player somehow returns mid-slide.
if (variable_instance_exists(id, "plat_mode_bar") && plat_mode_bar)
{
    if (!instance_exists(obj_plat_player))
        plat_bar_leaving = true;

    if (plat_bar_leaving)
    {
        // Accelerating exit: the further it has to go the faster it moves, so the retreat takes
        // roughly as long as the entrance rather than crawling.
        x_rel -= max(4, abs(x_rel) * 0.35);

        if (x_rel < -110)
        {
            instance_destroy();
            exit;
        }
    }
}

if (!surface_exists(healthbar_surf)) healthbar_surf = surface_create(96, 250);

surface_set_target(healthbar_surf);
draw_clear_alpha(c_white, 0);

if (i_ex(obj_battlecontroller) && obj_battlecontroller.rouxlsgridenabled == true && global.bmenuno == 0 && global.myfight == 0 && global.charturn == 0)
    yoffset = lerp(yoffset, -90, 0.25);
else
    yoffset = lerp(yoffset, 0, 0.25);

yy = cameray();
y = yy + 40 + yoffset;

// Camera-relative horizontal anchoring (see Create_0). The entrance used to rely on the
// built-in hspeed/friction integration, which moves x in room space -- fine in a battle where
// the view never scrolls, wrong in Platform Mode. Advance the slide by hand and keep x pinned
// to the camera so the bar stays put on screen while the world moves under it.
//
// Skipped while leaving: the exit runs its own offset in the block above and the two would
// otherwise fight over x_rel.
if (!plat_bar_leaving && x_slide > 0.05)
{
    x_rel += x_slide;
    x_slide = max(x_slide - 1, 0);     // matches the original friction of 1 per step
}

x = camerax() + x_rel;

gpu_set_fog(1, barcolors[4], 0, 0)
draw_sprite(spr_tensionbar, 1, 0, 0);
gpu_set_fog(0, c_white, 0, 0)

if (abs(apparent - global.tension) < 20) apparent = global.tension;
if (apparent < global.tension) apparent += 20;
if (apparent > global.tension) apparent -= 20;

if (apparent != current) {
    changetimer += 1;
    
    if (changetimer > 15) {
		
        if ((apparent - current) > 0)    current += 2;
        if ((apparent - current) > 10)   current += 2;
        if ((apparent - current) > 25)   current += 3;
        if ((apparent - current) > 50)   current += 4;
        if ((apparent - current) > 100)  current += 5;
		
        if ((apparent - current) < 0)    current -= 2;
        if ((apparent - current) < -10)  current -= 2;
        if ((apparent - current) < -25)  current -= 3;
        if ((apparent - current) < -50)  current -= 4;
        if ((apparent - current) < -100) current -= 5;
        
        if (abs(apparent - current) < 3) current = apparent;
    }
}

if (current > 0) {
    if (apparent < current) {
        draw_set_color(barcolors[0]);
        draw_rectangle(3, (0 + sprite_height) - 1, (0 + sprite_width) - 1, (0 + sprite_height) - ((current / global.maxtension) * sprite_height), false);
        draw_set_color(barcolors[1]);
        draw_rectangle(3, (0 + sprite_height) - 1, (0 + sprite_width) - 1, (0 + sprite_height) - ((apparent / global.maxtension) * sprite_height), false);
    }
    
    if (apparent > current) {
        draw_set_color(barcolors[2]);
        draw_rectangle(3, (0 + sprite_height) - 1, (0 + sprite_width) - 1, (0 + sprite_height) - ((apparent / global.maxtension) * sprite_height), false);
        draw_set_color(barcolors[1]);
        
        if (maxed == 1)
            draw_set_color(merge_color(barcolors[3], barcolors[1], 0.5));
        
        draw_rectangle(3, (0 + sprite_height) - 1, (0 + sprite_width) - 1, (0 + sprite_height) - ((current / global.maxtension) * sprite_height), false);
    }
    
    if (apparent == current) {
        draw_set_color(barcolors[1]);
        
        if (maxed == 1)
            draw_set_color(merge_color(barcolors[3], barcolors[1], 0.5));
        
        draw_rectangle(3, (0 + sprite_height) - 1, (0 + sprite_width) - 1, (0 + sprite_height) - ((current / global.maxtension) * sprite_height), false);
    }
}

shit = 0;

try
{
    if (global.tensionselect >= 0)
        shit = 1;
}
catch (_ex)
{
    shit = 2;
}

if (shit == 2)
    snd_play(snd_splat);

if (global.tensionselect > 0)
{
    tsiner += 1;
    draw_set_color(barcolors[2]);
	//gpu_set_blendmode_ext(bm_dest_colour, bm_src_alpha)
	var truealpha = abs(sin(tsiner / 8) * 0.5) + 0.2
	var color = barcolors[2]
    theight = (0 + sprite_height) - ((current / global.maxtension) * sprite_height);
    theight2 = theight + ((global.tensionselect / global.maxtension) * sprite_height);
    
    if (theight2 > ((0 + sprite_height) - 1)) {
        theight2 = (0 + sprite_height) - 1;
		color = merge_color(barcolors[2], c_black, 0.64);
		truealpha = 0.7
    }
    
	//draw_set_color(merge_color(c_black, color, clamp(truealpha, 0, 1)))
	draw_set_color(color)
	draw_set_alpha(truealpha)
	
    draw_rectangle(3, theight2, (0 + sprite_width) - 1, theight, false);
    draw_set_alpha(1);
	if EnableTensionbarAlphaFix {
		// Only Writes the Alpha, no Color Difference because adding Zero (c_black) to any Number doesn't add anything.
		gpu_set_blendmode(bm_add)
		draw_set_color(c_black)
		draw_rectangle(3, theight2, (0 + sprite_width) - 1, theight, false);
	}
	gpu_set_blendmode(bm_normal)
}
else
{
    tsiner++;
}

if (apparent > 20 && apparent < global.maxtension)
    draw_sprite(spr_tensionmarker, 0, 3, (0 + sprite_height) - ((current / global.maxtension) * sprite_height));

draw_sprite(spr_tensionbar, 0, 0, 0);
if EnableTensionbarSlicedCorners {
	gpu_set_blendmode(bm_subtract);
	draw_sprite_ext(spr_tensionbar_cutout, 0, 0, 0, 1, 1, 0, c_white, 1);
	gpu_set_blendmode(bm_normal);
}
surface_reset_target();
draw_surface(healthbar_surf, x, y);
draw_sprite(spr_tplogo, 0, x - 30, y + 30);
draw_set_color(c_white);
draw_set_font(global.mainbig_font);
flashsiner += 1;
tamt = floor((apparent / global.maxtension) * 100);
maxed = 0;

if (tamt < 100)
{
    draw_text(x - 30, y + 70, string_hash_to_newline(string(floor((apparent / global.maxtension) * 100))));
    draw_text(x - 25, y + 95, string_hash_to_newline("%"));
}

if (tamt >= 100)
{
    maxed = 1;
    draw_set_color(c_yellow);
    draw_text(x - 28, y + 70, string_hash_to_newline("M"));
    draw_text(x - 24, y + 90, string_hash_to_newline("A"));
    draw_text(x - 20, y + 110, string_hash_to_newline("X"));
}
