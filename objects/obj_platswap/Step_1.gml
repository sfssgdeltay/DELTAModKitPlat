if (!floortex_generated)
{
    // NOTE: Ch5 decompile passed raw compiled object index 956 = obj_platswap_prop.
    scr_addtosunshadows(obj_platswap_prop);
    
    with (obj_plat_floortex_FLOOR)
        initialize();
    
    with (obj_platswap_helper)
        init_platmode_all();
    
    floortex_generated = true;
}
