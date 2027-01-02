vsp += gra * global.delta_time_factor;
y += vsp * global.delta_time_factor;
if (y > ystart) {
    gra = 0;
    vsp = 0;
    y = ystart;
}
