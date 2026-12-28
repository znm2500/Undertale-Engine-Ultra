///@desc Draw
if (surface_exists(surface_target)) {
    if (instance_exists(battle_board) && surface_target == battle_board._surface) battle_board._flush_bones();
    surface_set_target(surface_target);
}
draw_self();
if (surface_exists(surface_target)) {
    surface_reset_target();
}
