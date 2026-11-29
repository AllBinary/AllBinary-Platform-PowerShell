# Generated Code Do Not Modify
# package org.allbinary.game.input

class CompleteMotionGestureInputEvent : AllBinaryEventObject {
    static [string] $jinterfaces = ' CompleteMotionGestureInputInterface '
    [object] $logUtil = $null
    [object] $name = $null
    [object] $motionGestureInput = $null

    [void] initFields_CompleteMotionGestureInputEvent() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.name = [StringUtil]::getInstance_0().EMPTY_STRING
        $this.motionGestureInput = [TouchMotionGestureFactory]::getInstance_0().NO_MOTION
    }
    [object] jinit_CompleteMotionGestureInputEvent_2($name_l, $motionGestureInput_l) {
        $this.jinit_AllBinaryEventObject_1($motionGestureInput_l)
        $this.initFields_CompleteMotionGestureInputEvent()
        $this.setName_1($name_l)
        try {
            $this.setMotionGestureInput_1($motionGestureInput_l)
        } catch {
            $jcaughtN67965 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67965, [Exception])) {
                $e = $jcaughtN67965
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'InputToGameKeyEventAction', $e)
            } else {
                throw $jcaughtN67965
            }
        }
        return $this
    }
    [void] setName_1($name_l) {
        $this.name = $name_l
    }
    [object] getName_0() {
        return $this.name
        return $null
    }
    [void] setMotionGestureInput_1($motionGestureInput_l) {
        $this.motionGestureInput = $motionGestureInput_l
    }
    [object] getMotionGestureInput_0() {
        return $this.motionGestureInput
        return $null
    }
}


