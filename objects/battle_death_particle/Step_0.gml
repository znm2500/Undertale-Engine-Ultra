if (_ps == -1) exit;
if (!instance_exists(_inst)) {
    instance_destroy();
    exit;
}

// 只扫描精灵的碰撞范围。扫完后等最后一批粒子淡出。
var left_edge = max(0, _inst.bbox_left);
var right_edge = min(room_width - 1, _inst.bbox_right);
var bottom = min(room_height - 1, _inst.bbox_bottom);
repeat (4) {
    if (_line > bottom) break;
    for (var px = left_edge; px <= right_edge; px += 2) {
        if (position_meeting(px, _line, _inst)) {
            part_particles_create(_ps, px, _line, _p, 1);
        }
    }
    _line += 2;
}
if (_line > bottom && part_particles_count(_ps) == 0) instance_destroy();
