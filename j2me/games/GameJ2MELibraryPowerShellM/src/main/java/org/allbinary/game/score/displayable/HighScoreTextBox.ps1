# Generated Code Do Not Modify
# package org.allbinary.game.score.displayable

class HighScoreTextBox : CustomTextBox {
    [object] $virtualKeyboardEventHandler = $null
    [object] $highScoreUtil = $null
    [object] $pleaseWait = $null
    [object] $paintable = $null
    [object] $submitted = $false

    [void] initFields_HighScoreTextBox() {
        $this.virtualKeyboardEventHandler = [VirtualKeyboardEventHandler]::getInstance_0()
        $this.pleaseWait = [SimpleTextPaintable]::new().jinit_SimpleTextPaintable_2($this.commonStrings.PLEASE_WAIT, [BasicColorFactory]::getInstance_0().WHITE)
        $this.paintable = [NullPaintable]::getInstance_0()
        $this.submitted = $false
    }
    [object] jinit_HighScoreTextBox_9($highScoresFactoryInterface, $highScoresHelper, $abeClientInformation, $gameInfo, $cmdListener, $name_l, $highScore, $backgrounBasicColor, $foregroundBasicColor_l) {
        $this.jinit_CustomTextBox_8($cmdListener, 'New High Score Enter Name:', $name_l, 12, [TextField]::ANY, [Font]::getDefaultFont_0(), $backgrounBasicColor, $foregroundBasicColor_l)
        $this.initFields_HighScoreTextBox()
        $this.highScoreUtil = [HighScoreUtil]::new().jinit_HighScoreUtil_7($highScoresFactoryInterface, $highScoresHelper, $abeClientInformation, $gameInfo, $cmdListener, $name_l, $highScore)
        $operatingSystemInterface = [OperatingSystemFactory]::getInstance_0().getOperatingSystemInstance_0()
        if ($operatingSystemInterface.isOverScan_0()) {
            $username = [InApplicationPurchaseFactory]::getInstance_0().getUserName_0()
            $this.getTextFieldItem_0().setString_1($username)
        }
        return $this
    }
    [void] initCommands_1($cmdListener) {
        $this.removeAllCommands_0()
        [PostGameCommandFactory]::getInstance_0().addCommands_1($this)
        $this.addCommand_1([HighScoreUtil]::SUBMIT_TEXTBOX_COMMAND)
        $this.setCommandListener_1($cmdListener)
    }
    [void] open_0() {
        $this.virtualKeyboardEventHandler.open_0()
        $this.paintable = [NullPaintable]::getInstance_0()
        ([CustomTextBox]$this).open_0()
    }
    [void] close_0() {
        $this.virtualKeyboardEventHandler.close_0()
        $this.paintable = $this.pleaseWait
        $this.repaintBehavior.onChangeRepaint_1($this)
        ([CustomTextBox]$this).close_0()
        $this.removeCommand_1([HighScoreUtil]::SUBMIT_TEXTBOX_COMMAND)
        $this.update_0()
        if ($this.submitted) {
            $this.highScoreUtil.saveHighScore_0()
        } else {
        }
        $this.paintable = [NullPaintable]::getInstance_0()
        $this.repaintBehavior.onChangeRepaint_1($this)
    }
    [void] update_0() {
        $name_l = $this.getTextFieldItem_0().getString_0()
        $this.highScoreUtil.update_1($name_l)
        ([CustomTextBox]$this).update_0()
    }
    [void] paint_1($graphics) {
        ([CustomTextBox]$this).paint_1($graphics)
        $this.paintable.paint_1($graphics)
    }
    [void] saveHighScore_0() {
        $this.highScoreUtil.saveHighScore_0()
    }
    [void] submit_0() {
        $this.highScoreUtil.submit_1($this)
    }
}


