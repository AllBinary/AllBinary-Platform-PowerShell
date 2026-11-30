# Generated Code Do Not Modify
# package org.allbinary.game.input.motion.action

class SingleKeyPressGameKeyFromMotionGestureEventListener : CompleteMotionGestureInputEventListener {
    [object] $logUtil = $null

    [void] initFields_SingleKeyPressGameKeyFromMotionGestureEventListener() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }

    [object] jinit_SingleKeyPressGameKeyFromMotionGestureEventListener_0() {
        $this.jinit_CompleteMotionGestureInputEventListener_0()
        $this.initFields_SingleKeyPressGameKeyFromMotionGestureEventListener()
        return $this
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onCompleteMotionGestureInputEvent_1($completeMotionGestureInputEvent) {
        try {
            $gameKeyCompleteMotionGestureInputEvent = $completeMotionGestureInputEvent
            $gameKeyEvent = $gameKeyCompleteMotionGestureInputEvent.getGameKeyEvent_0()
            [PressGameKeyEventHandler]::getInstance_0().fireEvent_1($gameKeyEvent)
        } catch {
            $jcaughtN67673 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN67673, [Exception])) {
                $e = $jcaughtN67673
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'onCompleteMotionGestureInputEvent', $e)
            } else {
                throw $jcaughtN67673
            }
        }
    }
}


