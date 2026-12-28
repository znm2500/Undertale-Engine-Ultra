event_inherited();
// 可击碎的箭头可能只剩一部分。
for (var i = 0; i < array_length(b); i++) {
    var _part = b[i];
    if (!instance_exists(_part)) continue;
    _part.type = type;
    _part.out = out;
    _part.x = x;
    _part.y = y;
    _part.length = (i == 0) ? length : length * scale;
    _part.angle = angle + (i == 0 ? 0 : (i == 1 ? extra_angle : -extra_angle));
}
