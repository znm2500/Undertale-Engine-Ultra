// 创建后由攻击面板填入本次伤害和 HP 快照，首帧从受击前的血量开始。
visible = true;
damage = round(damage);
_bar_hp = bar_hp_original;
var frames = max(1, ceil(display_time / global.delta_time_factor));
if (bar_visible && damage > 0 && bar_hp_max > 0) {
    var duration = min(bar_duration / global.delta_time_factor, frames * 0.75);
    Anim_Create(id, "_bar_hp", ANIM_TWEEN.LINEAR, ANIM_EASE.OUT, _bar_hp, bar_hp_target - _bar_hp, duration);
}
if (!global.classic_ui) {
    Anim_Create(id, "alpha", ANIM_TWEEN.CUBIC, ANIM_EASE.IN, 1, -1, frames * 0.25, frames * 0.75);
}
vsp = -4 / 1.5;
gra = 0.25;
alarm[1] = frames;
