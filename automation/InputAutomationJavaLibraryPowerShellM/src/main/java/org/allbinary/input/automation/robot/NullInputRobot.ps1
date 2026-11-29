# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot

class NullInputRobot : AbstractInputRobot {
    static [string] $jinterfaces = ' InputRobotInterface '
    [object] $logUtil = $null
    static [object] $LIBRARY_NAME = 'null'
    static [object] $NAME = 'NULL'

    [void] initFields_NullInputRobot() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_NullInputRobot_0() {
        $this.jinit_AbstractInputRobot_1($null)
        $this.initFields_NullInputRobot()
        return $this
    }
    [object] getName_0() {
        return [NullInputRobot]::NAME
        return $null
    }
    [object] getHelpSet_0() {
        return $null
        return $null
    }
    [object] getMousePoint_0() {
        return [PointFactory]::getInstance_2(0, 0)
        return $null
    }
    [void] keyPress_1($keycode) {
        $this.logUtil.putF_3(('KeyCode: ' + [JR]::str($keycode)), $this, 'keyPress')
    }
    [void] keyRelease_1($keycode) {
        $this.logUtil.putF_3(('KeyCode: ' + [JR]::str($keycode)), $this, 'keyRelease')
    }
    [void] mouseMove_2($x, $y) {
        $this.logUtil.putF_3(((('X: ' + [JR]::str($x)) + ' Y: ') + [JR]::str($y)), $this, 'mouseMove')
    }
    [void] mousePress_1($buttons) {
        $this.logUtil.putF_3(('Buttons: ' + [JR]::str($buttons)), $this, 'mousePress')
    }
    [void] mouseRelease_1($buttons) {
        $this.logUtil.putF_3(('Buttons: ' + [JR]::str($buttons)), $this, 'mouseRelease')
    }
    [object] createScreenCapture_1($screenRect) {
        return $null
        return $null
    }
    [void] delay_1($ms) {
    }
    [object] getAutoDelay_0() {
        return [JR]::i32(-1)
        return $null
    }
    [object] getPixelColor_2($x, $y) {
        return $null
        return $null
    }
    [object] isAutoWaitForIdle_0() {
        return $false
        return $null
    }
    [void] mouseWheel_1($wheelAmt) {
    }
    [void] setAutoDelay_1($ms) {
    }
    [void] setAutoWaitForIdle_1($isOn) {
    }
    [object] toString_0() {
        return 'DirectXWindowsInputRobot'
        return $null
    }
    [void] waitForIdle_0() {
    }
    [void] mouseMove_1($point) {
        ([AbstractInputRobot]$this).mouseMove_1($point)
    }
    [void] mouseMoveToTarget_1($rectangle) {
        ([AbstractInputRobot]$this).mouseMoveToTarget_1($rectangle)
    }
    [void] mouseMoveToTarget_3($rectangle, $x, $y) {
        ([AbstractInputRobot]$this).mouseMoveToTarget_3($rectangle, $x, $y)
    }
}


