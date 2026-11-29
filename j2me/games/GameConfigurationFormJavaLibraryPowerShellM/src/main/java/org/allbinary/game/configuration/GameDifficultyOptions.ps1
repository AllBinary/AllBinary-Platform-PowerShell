# Generated Code Do Not Modify
# package org.allbinary.game.configuration

class GameDifficultyOptions : CommandForm {
    [object] $meUtil = $null
    [object] $list = $null

    [void] initFields_GameDifficultyOptions() {
        $this.meUtil = [MIDPUtil]::getInstance_0()
    }
    [object] jinit_GameDifficultyOptions_5($commandListener, $title_l, $list_l, $backgrounBasicColor, $foregroundBasicColor) {
        $this.jinit_CommandForm_4($commandListener, $title_l, $backgrounBasicColor, $foregroundBasicColor)
        $this.initFields_GameDifficultyOptions()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.list = $list_l
        $this.update_0()
        $this.initCommands_1($commandListener)
        $gameDifficultyFactory = [GameDifficultyFactory]::getInstance_0()
        $this.setSelectedId_1($gameDifficultyFactory.getLevel_0())
        return $this
    }
    [void] open_0() {
        ([CommandForm]$this).open_0()
    }
    [void] close_0() {
        ([CommandForm]$this).close_0()
        $this.save_0()
    }
    [void] save_0() {
        $gameDifficultyFactory = [GameDifficultyFactory]::getInstance_0()
        $gameDifficultyFactory.setLevel_1($this.getSelectedId_0())
    }
    [void] initCommands_1($cmdListener) {
        $gameCommandsFactory = [GameCommandsFactory]::getInstance_0()
        $this.removeAllCommands_0()
        $this.addCommand_1($gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
        $this.setCommandListener_1($cmdListener)
    }
    [void] update_0() {
        $this.deleteAll_0()
        $this.add_3($this.list, 'Difficulty', [Choice]::EXCLUSIVE)
        ([CommandForm]$this).update_0()
    }
    [void] add_3($list_l, $name, $option) {
        $choiceGroup = $this.getChoiceGroup_3($list_l, $name, $option)
        if (($list_l.size_0() -gt 0)) {
            $choiceGroup.setSelectedIndex_2(0, $true)
        }
        $this.meUtil.appendItem_2($this, $choiceGroup)
    }
    [object] getChoiceGroup_3($list_l, $name, $option) {
        $METHOD_NAME = 'addChoiceGroup'
        $NAME = 'Adding Choice: '
        $choiceGroup = [ChoiceGroup]::new().jinit_ChoiceGroup_4($name, $option, [StringUtil]::getInstance_0().getArrayInstance_0(), [NullImage]::NULL_IMAGE_ARRAY)
        $size = $list_l.size_0()
        $anyType = $null
        $index = 0
        for (; ($index -lt $size); $index++) {
            $anyType = $list_l.objectArray[$index]
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($NAME).append_1($anyType.toString_0()).toString_0(), $this, $METHOD_NAME)
            $choiceGroup.append_2($anyType.toString_0(), [NullImage]::NULL_IMAGE)
        }
        return $choiceGroup
        return $null
    }
    [void] setSelectedId_1($id) {
        $choiceGroup = $this.get_1(0)
        $choiceGroup.setSelectedIndex_2($id, $true)
    }
    [object] getSelectedId_0() {
        $choiceGroup = $this.get_1(0)
        return $choiceGroup.getSelectedIndex_0()
        return $null
    }
    [object] getSelectedText_0() {
        $choiceGroup = $this.get_1(0)
        $value = [JInteger]::valueOf_1($choiceGroup.getString_1($choiceGroup.getSelectedIndex_0())).intValue_0()
        return $value
        return $null
    }
}


