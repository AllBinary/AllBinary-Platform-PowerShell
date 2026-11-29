# Generated Code Do Not Modify
# package org.allbinary.game.input.mapping

class MotionInputMappingEventListener : JObject {
    static [string] $jinterfaces = ' InputMappingEventListenerInterface '

    [void] initFields_MotionInputMappingEventListener() {
    }

    [object] jinit_MotionInputMappingEventListener_0() {
        $this.jinit_JObject_0()
        $this.initFields_MotionInputMappingEventListener()
        return $this
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onInputMappingEvent_1($inputMappingEvent) {
        [GameKeyCompleteMotionGestureInputEventFactory]::getInstance_0().updateAll_0()
        [BasicTouchInputFactory]::getInstance_0().updateAll_1($inputMappingEvent.getInputToGameKeyMapping_0())
    }
}


