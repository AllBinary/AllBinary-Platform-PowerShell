# Generated Code Do Not Modify
# package org.allbinary.android.input.motion

class BaseGameInputMotionEventProcessor : MotionEventProcessor {
    [object] $commonStrings = $null
    [object] $gameMotionGestureListener = $null

    [void] initFields_BaseGameInputMotionEventProcessor() {
        $this.commonStrings = [CommonStrings]::getInstance_0()
    }
    [object] jinit_BaseGameInputMotionEventProcessor_0() {
        $this.jinit_MotionEventProcessor_0()
        $this.initFields_BaseGameInputMotionEventProcessor()
        $this.gameMotionGestureListener = [GameMotionGestureListener]::new().jinit_GameMotionGestureListener_1([MotionGestureReceiveInterfaceFactory]::getInstance_0())
        $this.addListener_0()
        return $this
    }
    [void] process_1($motionEvent) {
    }
    [void] addListener_0() {
        $motionGesturesHandler = [BasicMotionGesturesHandler]::getInstance_0()
        $motionGesturesHandler.addListenerInterface_1($this.gameMotionGestureListener)
    }
}


