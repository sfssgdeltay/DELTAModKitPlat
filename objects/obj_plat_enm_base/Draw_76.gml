shakeremx = x;
shakeremy = y;

// No random shake. The flower parent jittered the sprite while 'shake' counted down,
// which is part of how a dying bloom comes apart; an ordinary enemy holds still and lets
// its own hit/defeat animation do the talking.
x += draw_offset_x;
y += draw_offset_y;

if (instance_exists(hurtflash))
{
    hurtflash.x = x;
    hurtflash.y = y;
    hurtflash.image_xscale = image_xscale;
    hurtflash.image_yscale = image_yscale;
    hurtflash.depth = depth - 1;
}

scr_prepare_parallax_draw(parallax_depth, 0.6);
