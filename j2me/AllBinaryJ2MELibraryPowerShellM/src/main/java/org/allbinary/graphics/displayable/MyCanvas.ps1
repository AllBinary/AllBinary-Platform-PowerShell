# Generated Code Do Not Modify
# package org.allbinary.graphics.displayable

class MyCanvas : Canvas {
    static [string] $jinterfaces = ' DisplayableInterface MyCommandInterface '
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $canvasStrings = $null
    [object] $stringUtil = $null
    [object] $displayInfo = $null
    [object] $name = $null
    [object] $childNameList = $null
    [object] $commandStack = $null
    [object] $commandListener = $null
    [object] $paused = $false
    [object] $touchME = $null

    [void] initFields_MyCanvas() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.canvasStrings = [CanvasStrings]::getInstance_0()
        $this.stringUtil = [StringUtil]::getInstance_0()
        $this.displayInfo = [DisplayInfoSingleton]::getInstance_0()
        $this.commandListener = [NullCommandListener]::NULL_COMMAND_LISTENER
        $this.touchME = [TouchJ2ME]::new().jinit_TouchJ2ME_0()
    }
    [object] jinit_MyCanvas_2($name_l, $childNameList_l) {
        $this.jinit_Canvas_0()
        $this.initFields_MyCanvas()
        $this.logUtil.putF_3($this.commonStrings.CONSTRUCTOR, $this, $this.commonStrings.CONSTRUCTOR)
        $this.displayInfo.update_2($this, $this.canvasStrings.CONSTRUCTOR)
        $this.name = $name_l
        $this.childNameList = $childNameList_l
        $this.commandStack = [StdUtil]::getInstance_0().createStack_0()
        return $this
    }
    [object] getWidth_0() {
        return ([Canvas]$this).getWidth_0()
        return $null
    }
    [object] getHeight_0() {
        return ([Canvas]$this).getHeight_0()
        return $null
    }
    [void] setFullScreenMode_1($mode) {
        ([Canvas]$this).setFullScreenMode_1($mode)
        $this.displayInfo.update_2($this, $this.canvasStrings.SET_FULL_SCREEN_MODE)
    }
    [void] sizeChanged_2($w, $h) {
        $this.displayInfo.update_2($this, $this.canvasStrings.SIZE_CHANGED)
    }
    [object] getCommandStack_0() {
        return $this.commandStack
        return $null
    }
    [object] isCommand_1($command) {
        return $this.commandStack.contains_1($command)
        return $null
    }
    [void] addCommand_1($command) {
        if ((-not $this.commandStack.contains_1($command))) {
            $this.commandStack.push_1($command)
            ([Canvas]$this).addCommand_1($command)
        }
    }
    [void] removeCommand_1($command) {
        $this.commandStack.removeElement_1($command)
        ([Canvas]$this).removeCommand_1($command)
    }
    [void] removeAllCommands_0() {
        $size = $this.commandStack.size_0()
        $index = 0
        for (; ($index -lt $size); $index++) {
            ([Canvas]$this).removeCommand_1($this.commandStack.pop_0())
        }
    }
    [void] setCommandListener_1($l) {
        ([Canvas]$this).setCommandListener_1($l)
        $this.commandListener = $l
    }
    [object] getCustomCommandListener_0() {
        return $this.commandListener
        return $null
    }
    [object] isPaused_0() {
        return $this.paused
        return $null
    }
    [void] removePauseCommand_0() {
        $this.removeCommand_1([MyCommandsFactory]::getInstance_0().PAUSE_COMMAND)
    }
    [void] pause_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.canvasStrings.PAUSE)
        $this.removePauseCommand_0()
        $this.addCommand_1([MyCommandsFactory]::getInstance_0().RESUME_COMMAND)
        $this.setPaused_1($true)
    }
    [void] unPause_0() {
        $this.logUtil.putF_3($this.commonStrings.START, $this, $this.canvasStrings.UN_PAUSE)
        $this.removeCommand_1([MyCommandsFactory]::getInstance_0().RESUME_COMMAND)
        $this.addCommand_1([MyCommandsFactory]::getInstance_0().PAUSE_COMMAND)
        $this.setPaused_1($false)
    }
    [void] process_0() {
        $this.displayInfo.process_0()
    }
    [void] paint_1($graphics) {
    }
    [void] draw_1($graphics) {
    }
    [object] hasChild_1($displayable) {
        return $this.childNameList.contains_1($displayable.name)
        return $null
    }
    [void] destroy_0() {
        $this.logUtil.putF_3('Destroyed MyCanvas', $this, 'destroy')
    }
    [void] setPaused_1($isPaused) {
        $this.paused = $isPaused
    }
    [void] keyPressedByDevice_2($keyCode, $deviceId) {
    }
    [void] keyRepeatedByDevice_2($keyCode, $deviceId) {
    }
    [void] keyReleasedByDevice_2($keyCode, $deviceId) {
    }
    [void] pointerDragged_2($x, $y) {
        $this.touchME.pointerDragged_2($x, $y)
    }
    [void] pointerPressed_2($x, $y) {
        $this.touchME.pointerPressed_2($x, $y)
    }
    [void] pointerReleased_2($x, $y) {
        $this.touchME.pointerReleased_2($x, $y)
    }
    [void] nextSong_3($nextSongSound, $leftVolume, $rightVolume) {
    }
}


