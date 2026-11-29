// Ported from DELTARUNE Ch5 scripts\d_make.
//
// The base project already defines d_make() in its instance_create script. These two
// Platform Mode companions were not present and are added here. They are kept in a
// separate script so no function name is defined twice.

function d_plat_exists(arg0)
{
    with (obj_dialoguer_plat)
    {
        if (priority >= arg0)
            return true;
    }
    
    return false;
}

function d_make_plat(arg0 = -1, arg1 = -1, arg2 = [], arg3 = -1, arg4 = -1, arg5 = false)
{
    // Callers in Ch5 pass an explicit `undefined` to mean "use the default". GML default
    // arguments do not apply to an explicitly passed undefined, so normalise first.
    if (arg0 == undefined) arg0 = -1;
    if (arg1 == undefined) arg1 = -1;
    if (arg2 == undefined) arg2 = [];
    if (arg3 == undefined) arg3 = -1;
    if (arg4 == undefined) arg4 = -1;
    if (arg5 == undefined) arg5 = false;
    
    with (obj_plat_foreground_writer)
        last_typer = -4;
    
    var _p = 10;
    
    if (arg1 != -1)
        _p = arg1;
    
    with (obj_dialoguer_plat)
    {
        if (priority <= _p)
            instance_destroy();
        else if (priority > _p)
            exit;
    }
    
    with (obj_choicer_neo)
        instance_destroy();
    
    var struct = {};
    
    if (arg0 != -1)
        struct.skippable = arg0;
    
    if (arg1 != -1)
        struct.priority = arg1;
    
    if (arg3 != -1)
        struct.draw_bg = arg3;
    
    if (arg4 != -1)
        struct.small = arg4;
    
    if (arg5 != false)
        struct.replace_round_with_floor = arg5;
    
    if (!arg0)
        struct.delays = arg2;
    
    var _____d = instance_create_depth(0, 0, 0, obj_dialoguer_plat, struct);
    return _____d;
}
