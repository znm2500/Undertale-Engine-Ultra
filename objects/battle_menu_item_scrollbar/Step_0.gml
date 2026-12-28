if (Battle_GetMenu() != BATTLE_MENU.ITEM) {
    Anim_Destroy(id);
    instance_destroy();
    exit;
}
NUMBER = Item_GetNumber();
var P = Battle_GetMenuChoiceItem();
var _target = y - 10 * floor(NUMBER / 2) + 10 * P;
if (_target != _yd_target) {
    _yd_target = _target;
    Anim_Destroy(id, "yd");
    if (!global.classic_ui) Anim_CreateTarget(id, "yd", ANIM_TWEEN.CUBIC, ANIM_EASE.OUT, yd, _target, 15);
}
if (global.classic_ui) yd = _target;
if (moveable = 1) {
    yy1 = y - 10 * floor(NUMBER / 2) - 10 - _arrow;
    yy2 = y - 10 * floor(NUMBER / 2) + 10 * NUMBER + _arrow;
}
