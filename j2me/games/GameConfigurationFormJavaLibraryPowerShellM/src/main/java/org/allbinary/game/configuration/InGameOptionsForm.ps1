# Generated Code Do Not Modify
# package org.allbinary.game.configuration

class InGameOptionsForm : CommandForm {
    static [object] $DISPLAY = $null
    static [object] $SAVE = $null
    static [object] $DEFAULT = $null

    static InGameOptionsForm() {
        [InGameOptionsForm]::DISPLAY = [JCommand]::new().jinit_JCommand_4('Options In Game', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        [InGameOptionsForm]::SAVE = [JCommand]::new().jinit_JCommand_4('Save', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
        [InGameOptionsForm]::DEFAULT = [JCommand]::new().jinit_JCommand_4('Default', [StringUtil]::getInstance_0().EMPTY_STRING, [JCommand]::SCREEN, 1)
    }

    [void] initFields_InGameOptionsForm() {
    }
    [object] jinit_InGameOptionsForm_4($commandListener, $title_l, $backgrounBasicColor, $foregroundBasicColor) {
        $this.jinit_CommandForm_4($commandListener, $title_l, $backgrounBasicColor, $foregroundBasicColor)
        $this.initFields_InGameOptionsForm()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $gameFeatureFormUtil = [GameFeatureFormUtil]::getInstance_0()
        $gameFeatureFormUtil.addChoiceGroup_3($this, [InGameFeatureChoiceGroups]::getExclusiveInstance_0().get_0(), [Choice]::EXCLUSIVE)
        $gameFeatureFormUtil.addChoiceGroup_3($this, [InGameFeatureChoiceGroups]::getMultipleInstance_0().get_0(), [Choice]::MULTIPLE)
        $this.initCommands_1($commandListener)
        return $this
    }
    [void] initCommands_1($cmdListener) {
        $this.removeAllCommands_0()
        $this.addCommand_1([GameCommandsFactory]::getInstance_0().CLOSE_AND_SHOW_GAME_CANVAS)
        $this.addCommand_1([InGameOptionsForm]::DEFAULT)
        $this.setCommandListener_1($cmdListener)
    }
}


