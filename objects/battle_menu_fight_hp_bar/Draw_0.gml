var dialog = battle._dialog[0];
var row = Battle_ConvertEnemySlotToMenuChoiceEnemy(enemy_slot);
if (!instance_exists(dialog) || row < 0) exit;

hp = Battle_GetEnemyHp(enemy_slot);
hp_max = Battle_GetEnemyHpMax(enemy_slot);
if (hp_max <= 0) exit;

var right_edge = battle_board.x + battle_board.right - 16;
var bar_x = min(dialog.x + dialog.width + 32, right_edge - width);
var bar_y = battle_board.y - battle_board.up + 25 + 32 * row;
var fill = ceil(width * clamp(hp / hp_max, 0, 1));
draw_sprite_ext(spr_pixel, 0, bar_x, bar_y, width, 17, 0, c_red, 1);
if (fill > 0) draw_sprite_ext(spr_pixel, 0, bar_x, bar_y, fill, 17, 0, c_lime, 1);
