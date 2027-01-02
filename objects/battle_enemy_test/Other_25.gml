///@desc FIGHT Defeat
var cx = Battle_GetEnemyCenterPosX(_enemy_slot) + _hit_offset;
var cy = Battle_GetEnemyCenterPosY(_enemy_slot);
var dust = instance_create_depth(cx, cy, DEPTH_BATTLE.ENEMY, battle_death_particle);
dust.sprite = sprite_index;
