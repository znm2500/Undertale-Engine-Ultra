///@desc End
// 血条走完再移除目标，让最后一击也能完整显示。
if (_damage_resolved && instance_exists(_target_enemy)
    && Battle_GetEnemy(_target_slot) == _target_enemy && Battle_GetEnemyHp(_target_slot) == 0) {
    Battle_CallEnemyEvent(BATTLE_ENEMY_EVENT.FIGHT_DEFEAT, _target_slot);
    // 自定义离场事件可能已经移走或替换了这个敌人。
    if (Battle_GetEnemy(_target_slot) == _target_enemy) {
        Battle_RemoveEnemy(_target_slot);
        instance_destroy(_target_enemy);
    }
}
