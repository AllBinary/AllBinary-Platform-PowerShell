# Generated Code Do Not Modify
# package org.allbinary.game.input

class CompleteMotionGestureInputEventHandler : BasicEventHandler {
    [object] $list = $null
    static [object] $SINGLETON = $null

    static CompleteMotionGestureInputEventHandler() {
        [CompleteMotionGestureInputEventHandler]::SINGLETON = [CompleteMotionGestureInputEventHandler]::new().jinit_CompleteMotionGestureInputEventHandler_0()
    }

    [void] initFields_CompleteMotionGestureInputEventHandler() {
        $this.list = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }
    static [object] getInstance_0() {
        return [CompleteMotionGestureInputEventHandler]::SINGLETON
        return $null
    }
    [object] jinit_CompleteMotionGestureInputEventHandler_0() {
        $this.jinit_BasicEventHandler_0()
        $this.initFields_CompleteMotionGestureInputEventHandler()
        return $this
    }
    [void] addListener_1($completeMotionGestureInputEventListener) {
        if ((-not $this.list.contains_1($completeMotionGestureInputEventListener))) {
            $this.list.add_1($completeMotionGestureInputEventListener)
        }
    }
    [void] removeAllListeners_0() {
        $this.list.clear_0()
        ([BasicEventHandler]$this).removeAllListeners_0()
    }
    [void] removeListener_1($eventListenerInterface) {
        $this.list.remove_1($eventListenerInterface)
        ([BasicEventHandler]$this).removeListener_1($eventListenerInterface)
    }
    [void] fireEvent_1($eventObject) {
        $index = $this.list.size_0()
        for (; ((--$index) -ge 0); ) {
            try {
                $completeMotionGestureInputEventListener = $this.list.objectArray[$index]
                $completeMotionGestureInputEventListener.onCompleteMotionGestureInputEvent_1($eventObject)
            } catch {
                $jcaughtN67809 = [JR]::caught($_)
                if ([JR]::instanceOf($jcaughtN67809, [Exception])) {
                    $e = $jcaughtN67809
                $this.logUtil.put_4($this.commonStrings.EXCEPTION, $this, [EventStrings]::getInstance_0().FIRE_EVENT, $e)
                } else {
                    throw $jcaughtN67809
                }
            }
        }
        ([BasicEventHandler]$this).fireEvent_1($eventObject)
    }
    [void] process_2($eventObject, $eventListenerInterface) {
        $completeMotionGestureInputEventListenerInterface = $eventListenerInterface
        $completeMotionGestureInputEventListenerInterface.onCompleteMotionGestureInputEvent_1($eventObject)
    }
}


