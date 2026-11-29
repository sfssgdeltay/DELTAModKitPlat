function scr_returnwait_gravity(arg0 = id, arg1 = arg0.y, arg2, arg3 = arg0.gravity, arg4 = arg0.vspeed)
{
    // Ch5 macro convention: an explicit undefined means "use the default".
    // GML default arguments do not apply to an explicit undefined, so normalise here.
    if (arg0 == undefined) arg0 = id;
    if (arg1 == undefined) arg1 = arg0.y;
    if (arg3 == undefined) arg3 = arg0.gravity;
    if (arg4 == undefined) arg4 = arg0.vspeed;

    var distance = abs(arg2 - arg1);
    var a = arg3 / 2;
    var b = arg4;
    var c = -distance;
    var result = (b * b) - (4 * a * c);
    
    if (result < 0)
    {
        debug_message("scr_returnwait_gravity() failed, result returned" + string(result));
        return -1;
    }
    
    var time = (-b + sqrt(result)) / (2 * a);
    return max(floor(time), 1);
}
