# Generated Code Do Not Modify
# package org.allbinary.game.input.event

class GameKeyEventFactory : JObject {
    [object] $logUtil = $null
    [object] $TOUCH_BUTTON_SOURCE_ID = 0
    [object] $MOTION_GESTURE_SOURCE_ID = 0
    [object] $MAX_SOURCES = 0
    [object] $ARRAY = $null
    static [object] $instance = $null

    static GameKeyEventFactory() {
        [GameKeyEventFactory]::instance = [NullUtil]::getInstance_0().NULL_OBJECT
    }

    [void] initFields_GameKeyEventFactory() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.TOUCH_BUTTON_SOURCE_ID = 2
        $this.MOTION_GESTURE_SOURCE_ID = 3
        $this.MAX_SOURCES = 4
        $this.ARRAY = [JR]::newArray2('object', $this.MAX_SOURCES, [InputFactory]::getInstance_0().MAX)
    }
    static [object] getInstance_0() {
        if (([JR]::eq([GameKeyEventFactory]::instance, [NullUtil]::getInstance_0().NULL_OBJECT))) {
            [GameKeyEventFactory]::instance = [GameKeyEventFactory]::new().jinit_GameKeyEventFactory_0()
        }
        return [GameKeyEventFactory]::instance
        return $null
    }
    [object] jinit_GameKeyEventFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameKeyEventFactory()
        return $this
    }
    [void] init_0() {
        $nullUtil = [NullUtil]::getInstance_0()
        $size = [InputFactory]::getInstance_0().MAX
        $index = $this.MAX_SOURCES
        for (; ((--$index) -ge 0); ) {
            $index2 = $size
            for (; ((--$index2) -ge 0); ) {
                $this.ARRAY[$index][$index2] = [GameKeyEvent]::createEvent_3($nullUtil.NULL_OBJECT, $index, $index2)
            }
        }
    }
    [object] getInstanceForKey_2($anyType, $key) {
        $gameKeyEvent = $this.ARRAY[$anyType.getSourceId_0()][$key]
        return $gameKeyEvent
        return $null
    }
    [object] getInstanceForInput_2($anyType, $input_) {
        $gameKeyEvent = $this.ARRAY[$anyType.getSourceId_0()][$input_.getId_0()]
        return $gameKeyEvent
        return $null
    }
}


