event_inherited();
image_blend = make_color_rgb(128, 0, 128);
point = [];

function ClearPoints() {
    for (var i = 0; i < array_length(point); i++) {
        point[i].destroyed = 1;
    }
    array_resize(point, 0);
    x_on = noone;
    y_on = noone;
    x_index = 0;
    y_index = 0;
    cross_start = noone;
    cross_target = noone;
    cross_step = 0;
    moving_direction = 0;
}
ClearPoints();

_crossable = function(xx, yy) {
    var able = 0;
	var boardcount = array_length(global.boards_array);
    for (var i = 0; i < boardcount; i++) {
        if (global.boards_array[i].cover) able &= !global.boards_array[i].contains(xx, yy);
        else able |= global.boards_array[i].contains(xx, yy);
    }
    return able;
}
function AddPoint(x, y, vertical, horizontal, hspeed = 0, vspeed = 0, duration = -1, auto_destroy = 0) {
    var p = {
        x: x,
        y: y,
        vertical: vertical,
        horizontal: horizontal,
        hspeed: hspeed,
        vspeed: vspeed,
        duration: duration,
        auto_destroy: auto_destroy,
		destroyed: 0
    }
        array_push(point, p);
    return p;
}