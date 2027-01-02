// 练习靶的靶心与挥刀、伤害数字使用同一个锚点。
if (_enemy_slot < 0) exit;
var cx = Battle_GetEnemyCenterPosX(_enemy_slot) + _hit_offset;
var cy = Battle_GetEnemyCenterPosY(_enemy_slot);
draw_sprite(sprite_index, 0, cx, cy);
