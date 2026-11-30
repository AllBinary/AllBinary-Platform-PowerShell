# Generated Code Do Not Modify
# package org.allbinary.game.input.motion.action

class GameKeyFromMotionGestureEventListener : CompleteMotionGestureInputEventListener {
    [object] $logUtil = $null
    [object] $previousGameKeyEvent = $null

    [void] initFields_GameKeyFromMotionGestureEventListener() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.previousGameKeyEvent = [GameKeyEvent]::NONE
    }

    [object] jinit_GameKeyFromMotionGestureEventListener_0() {
        $this.jinit_CompleteMotionGestureInputEventListener_0()
        $this.initFields_GameKeyFromMotionGestureEventListener()
        return $this
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onCompleteMotionGestureInputEvent_1($completeMotionGestureInputEvent) {
        try {
            $gameKeyCompleteMotionGestureInputEvent = $completeMotionGestureInputEvent
            $gameKeyEvent = $gameKeyCompleteMotionGestureInputEvent.getGameKeyEvent_0()
            if ((-not [JR]::eq($gameKeyEvent, $this.previousGameKeyEvent))) {
                if ((-not [JR]::eq($this.previousGameKeyEvent, [GameKeyEvent]::NONE))) {
                    [UpGameKeyEventHandler]::getInstance_0().fireEvent_1($this.previousGameKeyEvent)
                }
                $this.previousGameKeyEvent = $gameKeyEvent
                if (((-not [JR]::isNull($gameKeyEvent)) -and (-not [JR]::eq($gameKeyEvent, [GameKeyEvent]::NONE)))) {
                    [DownGameKeyEventHandler]::getInstance_0().fireEvent_1($gameKeyEvent)
                }
            }
        } catch {
            $jcaughtN68054 = [JR]::caught($_)
            if ([JR]::instanceOf($jcaughtN68054, [Exception])) {
                $e = $jcaughtN68054
            $commonStrings = [CommonStrings]::getInstance_0()
            $this.logUtil.put_4($commonStrings.EXCEPTION, $this, 'onCompleteMotionGestureInputEvent', $e)
            } else {
                throw $jcaughtN68054
            }
        }
    }
}


