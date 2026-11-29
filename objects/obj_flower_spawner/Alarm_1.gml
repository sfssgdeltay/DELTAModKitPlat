if (!silent)
{
    with (scr_vfx_above(spr_smokepuff))
    {
        image_speed = 2;
        die_animend = 1;
    }
}

for (var i = 0; i <= flowers; i++)
{
    if (instance_exists(flower[i]))
        instance_destroy(flower[i]);
}

if (activation_type == 0)
{
    // NOTE: the Ch5 decompile wrote a bare `obj_index` in this resource slot. `obj_index`
    // is an *instance variable* that already holds an object id (see Create_0: it is
    // assigned obj_plat_enm_book_simple, or _enemy.object_index). A bare name in a
    // resource slot is resolved by GML as a compile-time asset reference, which is why it
    // failed to compile. Passing the variable through unchanged is exactly what the
    // original code intends -- no asset lookup is needed.
    // The 5th argument (_memory) is the standard optional var_struct and is preserved.
    if (!instance_exists(obj_id))
    {
        obj_id = instance_create_depth(x, obj_spwnY, -5000, obj_index, _memory);
        obj_id.extflag = extflag;
        obj_id.__spawner = self;
        
        with (obj_id)
        {
            var _sign = sign(other.image_xscale);
            x_home = x;
            y_home = y;
            image_xscale = 0.25 * _sign;
            image_yscale = 0.25;
            image_angle = other.image_angle;
            
            if (!other.nolerp)
            {
                scr_lerpvar("image_xscale", image_xscale, abs(other.targetscale) * _sign, 8, 3, "out");
                scr_lerpvar("image_yscale", image_yscale, abs(other.targetscale), 8, 3, "out");
            }
        }
    }
}
