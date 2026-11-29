# Generated Code Do Not Modify
# package org.allbinary.game.input.event

class GameKeyEventHandler : JObject {
    [object] $logUtil = $null
    [object] $commonStrings = $null
    [object] $pressGameKeyEventHandler = $null
    [object] $upGameKeyEventHandler = $null
    [object] $downGameKeyEventHandler = $null
    static [object] $instance = $null

    static GameKeyEventHandler() {
        [GameKeyEventHandler]::instance = [GameKeyEventHandler]::new().jinit_GameKeyEventHandler_0()
    }

    [void] initFields_GameKeyEventHandler() {
        $this.logUtil = [LogUtil]::getInstance_0()
        $this.commonStrings = [CommonStrings]::getInstance_0()
        $this.pressGameKeyEventHandler = [PressGameKeyEventHandler]::getInstance_0()
        $this.upGameKeyEventHandler = [UpGameKeyEventHandler]::getInstance_0()
        $this.downGameKeyEventHandler = [DownGameKeyEventHandler]::getInstance_0()
    }

    [object] jinit_GameKeyEventHandler_0() {
        $this.jinit_JObject_0()
        $this.initFields_GameKeyEventHandler()
        return $this
    }
    static [object] getInstance_0() {
        return [GameKeyEventHandler]::instance
        return $null
    }
    [void] removeAllListeners_0() {
        $this.pressGameKeyEventHandler.removeAllListeners_0()
        $this.upGameKeyEventHandler.removeAllListeners_0()
        $this.downGameKeyEventHandler.removeAllListeners_0()
    }
    [void] addListenerForPlayer_2($eventListenerInterface, $playerInputId) {
        $this.logUtil.putF_3($eventListenerInterface.toString_0(), $this, $this.commonStrings.ADD_LISTENER)
        $this.pressGameKeyEventHandler.addListenerSingleThreaded_1($eventListenerInterface)
        $this.upGameKeyEventHandler.getInstanceForPlayer_1($playerInputId).addListenerSingleThreaded_1($eventListenerInterface)
        $this.downGameKeyEventHandler.getInstanceForPlayer_1($playerInputId).addListenerSingleThreaded_1($eventListenerInterface)
    }
    [void] addListener_1($eventListenerInterface) {
        $this.logUtil.putF_3($eventListenerInterface.toString_0(), $this, $this.commonStrings.ADD_LISTENER)
        $this.pressGameKeyEventHandler.addListenerSingleThreaded_1($eventListenerInterface)
        $this.upGameKeyEventHandler.addListenerSingleThreaded_1($eventListenerInterface)
        $this.downGameKeyEventHandler.addListenerSingleThreaded_1($eventListenerInterface)
    }
    [void] removeListener_1($eventListenerInterface) {
        $this.logUtil.putF_3($eventListenerInterface.toString_0(), $this, $this.commonStrings.REMOVE_LISTENER)
        $this.pressGameKeyEventHandler.removeListenerSingleThreaded_1($eventListenerInterface)
        $this.upGameKeyEventHandler.removeListenerSingleThreaded_1($eventListenerInterface)
        $this.downGameKeyEventHandler.removeListenerSingleThreaded_1($eventListenerInterface)
    }
}


