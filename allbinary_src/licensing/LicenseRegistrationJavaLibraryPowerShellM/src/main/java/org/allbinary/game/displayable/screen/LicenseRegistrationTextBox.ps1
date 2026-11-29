# Generated Code Do Not Modify
# package org.allbinary.game.displayable.screen

class LicenseRegistrationTextBox : CustomTextBox {
    [object] $logUtil = $null
    [object] $pleaseWaitPaintable = $null
    [object] $paintable = $null
    static [object] $DISPLAY_COMMAND = $null
    static [object] $SUBMIT_COMMAND = $null

    static LicenseRegistrationTextBox() {
        [LicenseRegistrationTextBox]::DISPLAY_COMMAND = [Command]::new().jinit_Command_4('Register', [StringUtil]::getInstance_0().EMPTY_STRING, [Command]::SCREEN, 3)
        [LicenseRegistrationTextBox]::SUBMIT_COMMAND = [Command]::new().jinit_Command_4('Submit', [StringUtil]::getInstance_0().EMPTY_STRING, [Command]::SCREEN, 3)
    }

    [void] initFields_LicenseRegistrationTextBox() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.pleaseWaitPaintable = [SimpleTextPaintable]::new().jinit_SimpleTextPaintable_2($this.commonStrings.PLEASE_WAIT, [BasicColorFactory]::getInstance_0().WHITE)
        $this.paintable = [NullPaintable]::getInstance_0()
    }
    [object] jinit_LicenseRegistrationTextBox_3($cmdListener, $backgrounBasicColor, $foregroundBasicColor_l) {
        $this.jinit_CustomTextBox_8($cmdListener, 'Enter Registration Code:', [StringUtil]::getInstance_0().EMPTY_STRING, 60, [TextField]::ANY, [Font]::getDefaultFont_0(), $backgrounBasicColor, $foregroundBasicColor_l)
        $this.initFields_LicenseRegistrationTextBox()
        return $this
    }
    [void] initCommands_1($cmdListener) {
        $this.removeAllCommands_0()
        $this.addCommand_1([GameCommandsFactory]::getInstance_0().CLOSE_AND_SHOW_GAME_CANVAS)
        $this.addCommand_1([GameCommandsFactory]::getInstance_0().TOGGLE_KEYBOARD)
        $this.addCommand_1([LicenseRegistrationTextBox]::SUBMIT_COMMAND)
        $this.setCommandListener_1($cmdListener)
    }
    [void] open_0() {
        try {
            $virtualKeyboardEventHandler = [VirtualKeyboardEventHandler]::getInstance_0()
            $virtualKeyboardEventHandler.fireEvent_1($virtualKeyboardEventHandler.SHOW_EVENT)
        } catch {
            $jcaughtN84880 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN84880, [Exception])) {
                $e = $jcaughtN84880
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'open', $e)
            } else {
                throw $jcaughtN84880
            }
        }
        ([CustomTextBox]$this).open_0()
        $this.paintable = [NullPaintable]::getInstance_0()
        $this.repaint_0()
    }
    [void] close_0() {
        try {
            $virtualKeyboardEventHandler = [VirtualKeyboardEventHandler]::getInstance_0()
            $virtualKeyboardEventHandler.fireEvent_1($virtualKeyboardEventHandler.HIDE_EVENT)
        } catch {
            $jcaughtN85152 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN85152, [Exception])) {
                $e = $jcaughtN85152
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, 'open', $e)
            } else {
                throw $jcaughtN85152
            }
        }
        $this.paintable = $this.pleaseWaitPaintable
        $this.repaint_0()
        ([CustomTextBox]$this).close_0()
    }
    [void] paint_1($graphics) {
        ([CustomTextBox]$this).paint_1($graphics)
        $this.paintable.paint_1($graphics)
    }
    [void] submit_0() {
        $commandListener_l = $this.getCustomCommandListener_0()
        $commandListener_l.commandAction_2([LicenseRegistrationTextBox]::SUBMIT_COMMAND, $this)
    }
}


