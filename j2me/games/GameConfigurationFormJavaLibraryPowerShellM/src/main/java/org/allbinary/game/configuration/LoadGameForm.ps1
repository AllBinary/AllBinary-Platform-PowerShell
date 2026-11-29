# Generated Code Do Not Modify
# package org.allbinary.game.configuration

class LoadGameForm : CommandForm {
    [object] $meUtil = $null
    [object] $areChoices = $false

    [void] initFields_LoadGameForm() {
        $this.meUtil = [MIDPUtil]::getInstance_0()
    }
    [object] jinit_LoadGameForm_4($commandListener, $title_l, $backgrounBasicColor, $foregroundBasicColor) {
        $this.jinit_CommandForm_4($commandListener, $title_l, $backgrounBasicColor, $foregroundBasicColor)
        $this.initFields_LoadGameForm()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $this.update_0()
        $this.initCommands_1($commandListener)
        return $this
    }
    [void] initCommands_1($cmdListener) {
        $gameCommandsFactory = [GameCommandsFactory]::getInstance_0()
        $this.removeAllCommands_0()
        $this.addCommand_1($gameCommandsFactory.LOAD_FILE)
        $this.addCommand_1($gameCommandsFactory.DELETE_FILE)
        $this.addCommand_1($gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
        $this.setCommandListener_1($cmdListener)
    }
    [void] update_0() {
        $list = [GamePersistanceSingleton]::getInstance_0().getIds_0()
        $this.deleteAll_0()
        if (($list.size_0() -gt 0)) {
            $this.add_3($list, 'Select A Saved Game', [Choice]::EXCLUSIVE)
            $this.areChoices = $true
        } else {
            $this.meUtil.appendItem_2($this, [StringItem]::new().jinit_StringItem_3('No Saved Games', [StringUtil]::getInstance_0().EMPTY_STRING, [LcduiItem]::PLAIN))
            $this.areChoices = $false
        }
        ([CommandForm]$this).update_0()
    }
    [void] add_3($list, $name, $option) {
        $choiceGroup = $this.getChoiceGroup_3($list, $name, $option)
        if (($list.size_0() -gt 0)) {
            $choiceGroup.setSelectedIndex_2(0, $true)
        }
        $this.meUtil.appendItem_2($this, $choiceGroup)
    }
    [object] getChoiceGroup_3($list, $name, $option) {
        $METHOD_NAME = 'getChoiceGroup'
        $ADDING_CHOICE = 'Adding Choice: '
        $choiceGroup = [ChoiceGroup]::new().jinit_ChoiceGroup_4($name, $option, [StringUtil]::getInstance_0().getArrayInstance_0(), [NullImage]::NULL_IMAGE_ARRAY)
        $size = $list.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            $anyType = $list.objectArray[$index]
            $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1($ADDING_CHOICE).append_1($anyType.toString_0()).toString_0(), $this, $METHOD_NAME)
            $choiceGroup.append_2($anyType.toString_0(), [NullImage]::NULL_IMAGE)
        }
        return $choiceGroup
        return $null
    }
    [object] getSelectedId_0() {
        if ($this.areChoices) {
            $choiceGroup = $this.get_1(0)
            return $choiceGroup.getSelectedIndex_0()
        } else {
            return [JR]::i32(-1)
        }
        return $null
    }
    [object] getSelectedText_0() {
        if ($this.areChoices) {
            $choiceGroup = $this.get_1(0)
            $value = [JInteger]::valueOf_1($choiceGroup.getString_1($choiceGroup.getSelectedIndex_0())).intValue_0()
            return $value
        } else {
            return [JR]::i32(-1)
        }
        return $null
    }
}


