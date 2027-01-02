depth=DEPTH_BATTLE.UI;
x=battle_board.x;
y=battle_board.y;

// 锁定本次攻击的实例，防止其他敌人离场后菜单行号变化或槽位被复用。
_target_slot=Battle_ConvertMenuChoiceEnemyToEnemySlot(Battle_GetMenuChoiceEnemy());
_target_enemy=Battle_GetEnemy(_target_slot);
_damage_resolved=false;
