if (enable == 1) {
    rott += rot;
    var count = array_length(bone);
    var dangle = 360 / max(1, count);
    for (var i = 0; i < count; i++) {
        if (!instance_exists(bone[i])) continue;
        var pos = RotateAround(x, y, (x + lengthdir_x(size_x, rott + dangle * i)), (y + lengthdir_y(size_y, rott + dangle * i)), x, y, angle);
        if (roting == 1) {
            bone[i].angle = point_direction(x, y, pos[0], pos[1]) + extra_angle;
        } else {
            bone[i].angle = point_direction(0, 0, lengthdir_x(size_x, dangle * i), lengthdir_y(size_y, dangle * i)) + extra_angle;
        }

        bone[i].x = pos[0];
        bone[i].y = pos[1];
        bone[i].out = out;
        bone[i].length = length;
        bone[i].type = type;
    }
}
