///@desc Turn Start
event_inherited();
// FIGHT 后允许连续试刀，其余入口保留原本的无限时弹幕测试。
if (Battle_GetMenuChoiceButton() == BATTLE_MENU_CHOICE_BUTTON.FIGHT) {
    Battle_SetTurnTime(2 * GAME_FPS);
}
