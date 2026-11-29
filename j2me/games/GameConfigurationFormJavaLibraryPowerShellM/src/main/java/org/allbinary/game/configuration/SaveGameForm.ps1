# Generated Code Do Not Modify
# package org.allbinary.game.configuration

class SaveGameForm : CommandForm {
    [object] $meUtil = $null
    static [object] $FORM = $null

    static SaveGameForm() {
        [SaveGameForm]::FORM = [CommandForm]::getNullCommandForm_0()
    }

    [void] initFields_SaveGameForm() {
        $this.meUtil = [MIDPUtil]::getInstance_0()
    }
    static [object] createForm_4($commandListener, $title_l, $backgrounBasicColor, $foregroundBasicColor) {
        [SaveGameForm]::FORM = [SaveGameForm]::new().jinit_SaveGameForm_4($commandListener, $title_l, $backgrounBasicColor, $foregroundBasicColor)
        return [SaveGameForm]::FORM
        return $null
    }
    static [object] getInstance_0() {
        return [SaveGameForm]::FORM
        return $null
    }
    [object] jinit_SaveGameForm_4($commandListener, $title_l, $backgrounBasicColor, $foregroundBasicColor) {
        $this.jinit_CommandForm_4($commandListener, $title_l, $backgrounBasicColor, $foregroundBasicColor)
        $this.initFields_SaveGameForm()
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CONSTRUCTOR)
        $timeString = [JLong]::toString_1([ABSystemWrapper]::getInstance_0().currentTimeMillis_0())
        $this.meUtil.appendItem_2($this, [TextField]::new().jinit_TextField_4('Name: ', $timeString, 30, [TextField]::ANY))
        $this.initCommands_1($commandListener)
        return $this
    }
    [void] initCommands_1($cmdListener) {
        $gameCommandsFactory = [GameCommandsFactory]::getInstance_0()
        $this.removeAllCommands_0()
        $this.addCommand_1($gameCommandsFactory.SAVE)
        $this.addCommand_1($gameCommandsFactory.CLOSE_AND_SHOW_GAME_CANVAS)
        $this.setCommandListener_1($cmdListener)
    }
}


