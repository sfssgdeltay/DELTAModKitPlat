function scr_musicer(arg0 = "dogcheck.ogg", arg1 = 0.7, arg2 = 1, arg3 = 0, arg4 = -1)
{
    // Ch5 macro convention: an explicitly passed undefined means "use the default".
    // GML default arguments do not apply to an explicit undefined, so normalise here.
    if (arg0 == undefined) arg0 = "dogcheck.ogg";
    if (arg1 == undefined) arg1 = 0.7;
    if (arg2 == undefined) arg2 = 1;
    if (arg3 == undefined) arg3 = 0;
    if (arg4 == undefined) arg4 = -1;

    var musicer = instance_create_depth(0, 0, 0, obj_musicer_gen);
    musicer.song = arg0;
    musicer.volume = arg1;
    musicer.pitch = arg2;
    musicer.delay = arg3;
    musicer.fadein = arg4;
    return musicer;
}
