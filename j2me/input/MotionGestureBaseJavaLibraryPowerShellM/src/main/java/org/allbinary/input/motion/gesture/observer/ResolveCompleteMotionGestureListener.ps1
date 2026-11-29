# Generated Code Do Not Modify
# package org.allbinary.input.motion.gesture.observer

class ResolveCompleteMotionGestureListener : JObject {
    static [string] $jinterfaces = ' CompleteMotionGestureListenerInterface '
    [object] $logUtil = $null

    [void] initFields_ResolveCompleteMotionGestureListener() {
        $this.logUtil = [LogUtil]::getInstance_0()
    }
    [object] jinit_ResolveCompleteMotionGestureListener_0() {
        $this.jinit_JObject_0()
        $this.initFields_ResolveCompleteMotionGestureListener()
        $commonStrings = [CommonStrings]::getInstance_0()
        $this.logUtil.putF_3('MotionGesture to CompleteMotionGesture Reciever', $this, $commonStrings.CONSTRUCTOR)
        [CompleteMotionGestureInputEventHandler]::getInstance_0().addListener_1([GameKeyFromMotionGestureEventListener]::new().jinit_GameKeyFromMotionGestureEventListener_0())
        return $this
    }
    [void] onMotionGestureCompleted_1($list) {
        $configuration = [MotionGestureConfigurationFactory]::getInstance_0()
        $commandActionsList = $configuration.getAssociateCommandActionsList_0()
        $size = $commandActionsList.size_0()
        $index = [JR]::i32($size - 1)
        for (; ($index -ge 0); $index--) {
            $association = $commandActionsList.objectArray[$index]
            if (($association.isMotionGestureArrayEquals_1($list) -eq $true)) {
                $completeMotionGestureInputEvent = $association.getCommandAction_0()
                [CompleteMotionGestureInputEventHandler]::getInstance_0().fireEvent_1($completeMotionGestureInputEvent)
                break
            }
        }
    }
}


