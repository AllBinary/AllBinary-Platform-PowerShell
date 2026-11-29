# Generated Code Do Not Modify
# package org.allbinary.input.automation

class AbstractInputRobot : JObject {
    [object] $logUtil = $null
    [object] $helpSet = $null

    [void] initFields_AbstractInputRobot() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_AbstractInputRobot_1($helpSet_l) {
        $this.jinit_JObject_0()
        $this.initFields_AbstractInputRobot()
        $this.setHelpSet_1($helpSet_l)
        return $this
    }
    [object] getHelpSet_0() {
        return $this.helpSet
        return $null
    }
    [void] mouseMove_1($point) {
        $this.mouseMove_2($point.x, $point.y)
        $this.logUtil.putF_3(((('Moved Mouse To: x: ' + [JR]::str($point.x)) + ' y: ') + [JR]::str($point.y)), $this, 'moveMouse')
    }
    [void] mouseMoveToTarget_3($rectangle, $x, $y) {
        $point = [PointHelper]::getCenterPoint_1($rectangle)
        $this.mouseMove_2(($point.x + $x), ($point.y + $y))
        $this.logUtil.putF_3(((((('Moved Mouse To: x: ' + [JR]::str($point.x)) + ' y: ') + [JR]::str($point.y)) + ' in the middle of: ') + [JR]::str($rectangle)), $this, 'moveMouseToTarget')
    }
    [void] mouseMoveToTarget_1($rectangle) {
        $this.mouseMoveToTarget_3($rectangle, 0, 0)
    }
    [void] mouseMove_2($x, $y) {
        throw [JR]::throwable([RuntimeException]::new().jinit_RuntimeException_0())
    }
    [void] setHelpSet_1($helpSet_l) {
        $this.helpSet = $helpSet_l
    }
}


