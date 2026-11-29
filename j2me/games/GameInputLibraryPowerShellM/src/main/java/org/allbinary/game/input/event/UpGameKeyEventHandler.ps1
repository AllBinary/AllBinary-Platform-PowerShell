# Generated Code Do Not Modify
# package org.allbinary.game.input.event

class UpGameKeyEventHandler : UpGameKeyEventHandlerBase {
    [object] $playerInputIdFactory = $null
    static [object] $instance = $null
    static [object] $instanceArray = $null

    static UpGameKeyEventHandler() {
        [UpGameKeyEventHandler]::instance = [UpGameKeyEventHandler]::new().jinit_UpGameKeyEventHandler_0()
        [UpGameKeyEventHandler]::instanceArray = [object[]]@([UpGameKeyEventHandlerBase]::new().jinit_UpGameKeyEventHandlerBase_0(), [UpGameKeyEventHandlerBase]::new().jinit_UpGameKeyEventHandlerBase_0(), [UpGameKeyEventHandlerBase]::new().jinit_UpGameKeyEventHandlerBase_0(), [UpGameKeyEventHandlerBase]::new().jinit_UpGameKeyEventHandlerBase_0(), [UpGameKeyEventHandlerBase]::new().jinit_UpGameKeyEventHandlerBase_0(), [UpGameKeyEventHandlerBase]::new().jinit_UpGameKeyEventHandlerBase_0())
    }

    [void] initFields_UpGameKeyEventHandler() {
        $this.playerInputIdFactory = [LocalPlayerInputIdFactory]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [UpGameKeyEventHandler]::instance
        return $null
    }
    [object] getInstanceForDevice_1($deviceId) {
        $playerInputId = $this.playerInputIdFactory.getPlayerForDevice_1($deviceId)
        return [UpGameKeyEventHandler]::instanceArray[$playerInputId]
        return $null
    }
    [object] getInstanceForPlayer_1($playerInputId) {
        return [UpGameKeyEventHandler]::instanceArray[$playerInputId]
        return $null
    }
    [object] jinit_UpGameKeyEventHandler_0() {
        $this.jinit_UpGameKeyEventHandlerBase_0()
        $this.initFields_UpGameKeyEventHandler()
        return $this
    }
    [void] removeAllListeners_0() {
        ([UpGameKeyEventHandlerBase]$this).removeAllListeners_0()
        $index = [JR]::i32([UpGameKeyEventHandler]::instanceArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            [UpGameKeyEventHandler]::instanceArray[$index].removeAllListeners_0()
        }
    }
    [void] removeListenerSingleThreaded_1($eventListenerInterface) {
        ([UpGameKeyEventHandlerBase]$this).removeListenerSingleThreaded_1($eventListenerInterface)
        $index = [JR]::i32([UpGameKeyEventHandler]::instanceArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            [UpGameKeyEventHandler]::instanceArray[$index].removeListenerSingleThreaded_1($eventListenerInterface)
        }
    }
    [void] removeListener_1($eventListenerInterface) {
        ([UpGameKeyEventHandlerBase]$this).removeListener_1($eventListenerInterface)
        $index = [JR]::i32([UpGameKeyEventHandler]::instanceArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            [UpGameKeyEventHandler]::instanceArray[$index].removeListener_1($eventListenerInterface)
        }
    }
}


