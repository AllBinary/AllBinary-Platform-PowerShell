# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture

class MotionGestureToMotionGestureActionAssociation : JObject {
    [object] $list = $null
    [object] $motionGestureAction = $null

    [void] initFields_MotionGestureToMotionGestureActionAssociation() {
    }
    [object] jinit_MotionGestureToMotionGestureActionAssociation_2($list_l, $commandAction) {
        $this.jinit_JObject_0()
        $this.initFields_MotionGestureToMotionGestureActionAssociation()
        $this.list = $list_l
        $this.motionGestureAction = $commandAction
        return $this
    }
    [object] getMotionGesture_0() {
        return $this.list
        return $null
    }
    [void] setMotionGestures_1($list_l) {
        $this.list = $list_l
    }
    [object] getCommandAction_0() {
        return $this.motionGestureAction
        return $null
    }
    [void] setMotionGestureAction_1($commandAction) {
        $this.motionGestureAction = $commandAction
    }
    [object] isMotionGestureArrayEquals_1($aList) {
        $size = $aList.size_0()
        if (($this.list.size_0() -ne $size)) {
            return $false
        }
        $i = [JR]::i32($size - 1)
        for (; ($i -ge 0); $i--) {
            if ((-not [JR]::eq($aList.objectArray[$i], $this.list.objectArray[$i]))) {
                return $false
            }
        }
        return $true
        return $null
    }
}


