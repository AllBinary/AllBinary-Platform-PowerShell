# Generated Code Do Not Modify
# package org.allbinary.input.automation.robot

class InputRobot : JObject {
    static [string] $jinterfaces = ' InputRobotInterface '
    [object] $logUtil = $null
    [object] $robot = $null
    static [object] $NAME = 'Java Robot'

    [void] initFields_InputRobot() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_InputRobot_1($graphicsDevice) {
        $this.jinit_JObject_0()
        $this.initFields_InputRobot()
        $this.robot = [Robot]::new().jinit_Robot_1($graphicsDevice)
        return $this
    }
    [object] getName_0() {
        return [InputRobot]::NAME
        return $null
    }
    [object] getHelpSet_0() {
        return $null
        return $null
    }
    [object] getMousePoint_0() {
        $point = [MouseInfo]::getPointerInfo_0().getLocation_0()
        return $point
        return $null
    }
    [void] mouseMoveToTarget_3($rectangle, $x, $y) {
        $point = [PointHelper]::getCenterPoint_1($rectangle)
        $this.robot.mouseMove_2(($point.x + $x), ($point.y + $y))
        $message = [StringMaker]::new().jinit_StringMaker_0().append_1('Moved Mouse To: x: ').appendint_1($point.x).append_1(' y: ').appendint_1($point.y).append_1(' in the middle of: ').append_1([StringUtil]::getInstance_0().toString_1($rectangle)).toString_0()
        $this.logUtil.putF_3($message, $this, 'moveMouseToTarget')
    }
    [void] mouseMove_1($point) {
        $this.mouseMove_2($point.x, $point.y)
    }
    [void] mouseMove_2([int]$x, [int]$y) {
        $this.robot.mouseMove_2($x, $y)
        $message = [StringMaker]::new().jinit_StringMaker_0().append_1('Moved Mouse To: x: ').appendint_1($x).append_1(' y: ').appendint_1($y).toString_0()
        $this.logUtil.putF_3($message, $this, 'moveMouse')
    }
    [void] mouseMoveToTarget_1($rectangle) {
        $this.mouseMoveToTarget_3($rectangle, 0, 0)
    }
    [object] createScreenCapture_1($screenRect) {
        return $this.robot.createScreenCapture_1($screenRect)
        return $null
    }
    [void] delay_1($ms) {
        $this.robot.delay_1($ms)
    }
    [object] getAutoDelay_0() {
        return $this.robot.getAutoDelay_0()
        return $null
    }
    [object] getPixelColor_2($x, $y) {
        return $this.robot.getPixelColor_2($x, $y)
        return $null
    }
    [object] isAutoWaitForIdle_0() {
        return $this.robot.isAutoWaitForIdle_0()
        return $null
    }
    [void] keyPress_1($keycode) {
        $this.robot.keyPress_1($keycode)
    }
    [void] keyRelease_1($keycode) {
        $this.robot.keyRelease_1($keycode)
    }
    [void] mouseMove_2([object]$x, [object]$y) {
        $this.robot.mouseMove_2($x, $y)
    }
    [void] mousePress_1($buttons) {
        $this.robot.mousePress_1($buttons)
    }
    [void] mouseRelease_1($buttons) {
        $this.robot.mouseRelease_1($buttons)
    }
    [void] mouseWheel_1($wheelAmt) {
        $this.robot.mouseWheel_1($wheelAmt)
    }
    [void] setAutoDelay_1($ms) {
        $this.robot.setAutoDelay_1($ms)
    }
    [void] setAutoWaitForIdle_1($isOn) {
        $this.robot.setAutoWaitForIdle_1($isOn)
    }
    [object] toString_0() {
        return $this.robot.toString_0()
        return $null
    }
    [void] waitForIdle_0() {
        $this.robot.waitForIdle_0()
    }
    [void] on_0() {
    }
    [void] off_0() {
    }
}


