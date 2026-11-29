# Generated Code Do Not Modify
# package org.allbinary.game.input.motion.action

class GameKeyCompleteMotionGestureInputEventFactory : JObject {
    [object] $logUtil = $null
    [object] $eventList = $null
    static [object] $SINGLETON = $null

    static GameKeyCompleteMotionGestureInputEventFactory() {
        [GameKeyCompleteMotionGestureInputEventFactory]::SINGLETON = [GameKeyCompleteMotionGestureInputEventFactory]::new().jinit_GameKeyCompleteMotionGestureInputEventFactory_0()
    }

    [void] initFields_GameKeyCompleteMotionGestureInputEventFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.eventList = [BasicArrayListD]::new().jinit_BasicArrayListD_0()
    }

    [object] jinit_GameKeyCompleteMotionGestureInputEventFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameKeyCompleteMotionGestureInputEventFactory()
        return $this
    }
    static [object] getInstance_0() {
        return [GameKeyCompleteMotionGestureInputEventFactory]::SINGLETON
        return $null
    }
    [void] add_1($gameKeyCompleteMotionGestureInputEvent) {
        $this.eventList.add_1($gameKeyCompleteMotionGestureInputEvent)
    }
    [void] updateAll_0() {
        $this.logUtil.putF_3([StringMaker]::new().jinit_StringMaker_0().append_1([CommonLabels]::getInstance_0().START_LABEL).appendint_1($this.eventList.size_0()).toString_0(), $this, 'updateAll')
        $index = [JR]::i32($this.eventList.size_0() - 1)
        for (; ($index -ge 0); $index--) {
            $gameKeyCompleteMotionGestureInputEvent = $this.eventList.objectArray[$index]
            $gameKeyCompleteMotionGestureInputEvent.update_0()
        }
    }
}


