///@desc Damage
if (_damage_resolved) exit;
_damage_resolved = true;
if (!instance_exists(_target_enemy) || Battle_GetEnemy(_target_slot) != _target_enemy) exit;

var amount = max(0, round(Battle_GetMenuFightDamage()));
var before = Battle_GetEnemyHp(_target_slot);
if (amount > 0) {
    Battle_SetEnemyHp(_target_slot, before - amount);
    audio_play_sound(snd_damage, 0, false);
}

var cx = Battle_GetEnemyCenterPosX(_target_slot);
var cy = Battle_GetEnemyCenterPosY(_target_slot);
var popup = instance_create_depth(cx, max(36, cy - 80), DEPTH_BATTLE.UI, battle_damage);
popup.damage = amount;
popup.bar_visible = amount > 0;
popup.bar_hp_max = Battle_GetEnemyHpMax(_target_slot);
popup.bar_hp_original = before;
popup.bar_hp_target = Battle_GetEnemyHp(_target_slot);
if (Battle_GetMenuFightDamageTime() > 0) {
    popup.display_time = Battle_GetMenuFightDamageTime();
}
if (popup.bar_hp_target < before) {
    Battle_CallEnemyEvent(BATTLE_ENEMY_EVENT.FIGHT_HIT, _target_slot);
}
