# Generated Code Do Not Modify
# package org.allbinary.game.displayable.canvas

class GameEventHandlerUtil : JObject {

    [void] initFields_GameEventHandlerUtil() {
    }

    [object] jinit_GameEventHandlerUtil_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameEventHandlerUtil()
        return $this
    }
    static [void] removeAllListeners_0() {
        [BasicMotionGesturesHandler]::getInstance_0().removeAllListeners_0()
        [GameKeyEventHandler]::getInstance_0().removeAllListeners_0()
        [GameInputMotionEventProcessorFactory]::getInstance_0().addListener_0()
    }
}


