function Battle_GetBoardSurface() {
    // 其他对象读取或绘制内容层之前，先提交排在它前面的骨头。
    if (battle_board._bone_count > 0) battle_board._flush_bones();
    return battle_board._surface;
}
