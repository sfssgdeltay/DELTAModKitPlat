// Ported from DELTARUNE Ch5 Platform Mode.
// Extra helper functions from Ch5 scripts whose main entry points already exist
// in the base project. Only the functions not otherwise defined are included here.

// --- from scripts/c_imagespeed ---

function c_image_speed(arg0)
{
    c_cmd("imagespeed", arg0, 0, 0, 0);
}

// --- from scripts/c_talk_wait ---

function c_talkwait()
{
    c_talk_wait();
}

// --- from scripts/c_wait_box ---

function c_wait_msg(arg0)
{
    c_cmd("waitbox", arg0, 0, 0, 0);
}

// --- from scripts/c_walktoobject ---

function c_walkto(arg0, arg1, arg2 = "none")
{
    c_walkdirect(arg0.x, arg0.y, arg1);
    
    if (arg2 != "none")
        c_delayfacing(arg1 + 1, arg2);
}

// --- from scripts/scr_lerpvar ---

function scr_lerpcol()
{
    if (argument_count < 6)
        ___lerpvar = scr_lerpcol_instance(id, argument[0], argument[1], argument[2], argument[3]);
    else
        ___lerpvar = scr_lerpcol_instance(id, argument[0], argument[1], argument[2], argument[3], argument[4], argument[5]);
    
    return ___lerpvar;
}

// --- from scripts/scr_script_delayed ---

function delay_function(arg0, arg1)
{
    return scr_script_delayed(arg0, arg1);
}


function scr_script_delayed_until()
{
    var __scriptdelay = instance_create(0, 0, obj_script_delayed_function);
    __scriptdelay.script = argument[0];
    __scriptdelay.condition = argument[1];
    __scriptdelay.target = id;
    
    for (var __i = 0; __i < (argument_count - 2); __i++)
        __scriptdelay.script_arg[__i] = argument[__i + 2];
    
    __scriptdelay.arg_count = argument_count - 2;
    return __scriptdelay;
}
