// Timing adapted from chapter3 obj_roaringknight_splitslash/Step_0.
//
// The original spends 30 frames winding up because it is a telegraphed enemy attack. Here the
// cut is the payoff for a hit that already landed, so there is no wind-up at all -- the blade
// flashes on the very next frame. That leaves the thin line in Draw_0 purely decorative: it
// appears together with the slash instead of building up to it.

timer++;

// --- The strike (immediate) ------------------------------------------------------
if (!slash)
{
    slash = true;
    sprite_index = spr_rk_quickslash;
    image_index = 0;
    image_speed = 0.34;          // four frames, roughly 12 steps
    image_blend = c_red;         // crimson blade rather than the original white
    image_yscale = 2;
    x += xoffset;
    y += yoffset;

    snd_play(snd_bigcut, 1, 0.9 + (random(4) / 10));

    // Debris burst: 16 streaks of spr_knight_slash_mark thrown along the blade line,
    // driven into the two hemispheres either side of the cut.
    // NOTE: stored on the instance rather than in locals -- `with (_d)` below runs in the
    // debris instance, and `var`-scoped locals are not visible through `other`.
    debris_half = image_angle + ((image_xscale < 0) ? 180 : 0);
    debris_dirx = lengthdir_x(60, debris_half);
    debris_diry = lengthdir_y(60, debris_half);

    for (var i = 0; i < 16; i++)
    {
        var _d = instance_create_depth(x, y, depth - 1, obj_afterimage);

        // Every value the debris needs is read through `other`, so it has to live on this
        // instance -- `var` locals do not resolve inside a `with` that changes self.
        debris_spd  = random_range(10, 20);
        debris_even = ((i % 2) == 0);

        with (_d)
        {
            sprite_index = spr_knight_slash_mark;
            image_alpha = 1;
            image_blend = c_red;         // match the crimson blade
            fadeSpeed = 0.04 + random(0.02);
            speed = other.debris_spd + random_range(-2, 2);
            direction = other.image_angle + 180 + (((20 - other.debris_spd) * choose(-1, 1)) / 2);

            if (other.debris_even)
            {
                direction -= 180;
                speed *= 0.75;
                x += other.debris_dirx;
                y += other.debris_diry;
            }
            else
            {
                x -= other.debris_dirx;
                y -= other.debris_diry;
            }

            image_angle = direction;
            image_xscale = speed / 10;
            image_yscale = 0.1;
        }
    }
}

if (timer > lifetime)
    instance_destroy();
