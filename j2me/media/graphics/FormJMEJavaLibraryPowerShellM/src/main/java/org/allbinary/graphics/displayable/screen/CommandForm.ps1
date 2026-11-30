# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable.screen

class CommandForm : Form {
    static [string] $jinterfaces = ' MyCommandInterface MenuListener '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $repaintProcessor = $null
    [object] $commandStack = $null
    static [object] $NULL_COMMAND_FORM = $null

    static CommandForm() {
        [CommandForm]::NULL_COMMAND_FORM = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_CommandForm() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.repaintProcessor = [ScreenRepaintProcessorFactory]::getInstance_0().create_1($this)
    }
    static [object] getNullCommandForm_0() {
        if (([JR]::eq([CommandForm]::NULL_COMMAND_FORM, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [CommandForm]::NULL_COMMAND_FORM = [CommandForm]::new().jinit_CommandForm_4([NullCommandListener]::NULL_COMMAND_LISTENER, [StringUtil]::getInstance_0().EMPTY_STRING, [BasicColorFactory]::getInstance_0().BLACK, [BasicColorFactory]::getInstance_0().WHITE)
        }
        return [CommandForm]::NULL_COMMAND_FORM
        return $null
    }
    [object] jinit_CommandForm_4($commandListener, $formTitle, $backgrounBasicColor, $foregroundBasicColor) {
        $this.jinit_Form_1($formTitle)
        $this.initFields_CommandForm()
        $this.commandStack = [StdUtil]::getInstance_0().createStack_0()
        try {
            $this.repaintProcessor.process_0()
        } catch {
            $jcaughtN69230 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN69230, [Exception])) {
                $e = $jcaughtN69230
            $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, $this.commonStrings.CONSTRUCTOR, $e)
            } else {
                throw $jcaughtN69230
            }
        }
        return $this
    }
    [void] initCommands_1($cmdListener) {
    }
    [void] open_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, 'open')
    }
    [void] close_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.commonStrings.CLOSE)
    }
    [void] update_0() {
        $this.repaintProcessor.process_0()
    }
    [object] getSourceId_0() {
        return 0
        return $null
    }
    [void] addCommand_1($command) {
        $this.commandStack.push_1($command)
        ([Form]$this).addCommand_1($command)
    }
    [void] removeAllCommands_0() {
        $size = $this.commandStack.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            ([Form]$this).removeCommand_1($this.commandStack.pop_0())
        }
    }
}


