shader_replace_simple_set_hook(shd_grayscale_fade);
shader_set_uniform_f(__grayscalefade, clamp01(hp / __max_hp));
draw_self();
shader_replace_simple_reset_hook();
