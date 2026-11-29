# Generated Code Do Not Modify
# package org.allbinary.game.input.event

class UpKeyEventHandler : UpKeyEventHandlerBase {
    [object] $playerInputIdFactory = $null
    static [object] $instance = $null
    static [object] $instanceArray = $null

    static UpKeyEventHandler() {
        [UpKeyEventHandler]::instance = [UpKeyEventHandler]::new().jinit_UpKeyEventHandler_0()
        [UpKeyEventHandler]::instanceArray = [object[]]@([UpKeyEventHandlerBase]::new().jinit_UpKeyEventHandlerBase_0(), [UpKeyEventHandlerBase]::new().jinit_UpKeyEventHandlerBase_0(), [UpKeyEventHandlerBase]::new().jinit_UpKeyEventHandlerBase_0(), [UpKeyEventHandlerBase]::new().jinit_UpKeyEventHandlerBase_0(), [UpKeyEventHandlerBase]::new().jinit_UpKeyEventHandlerBase_0(), [UpKeyEventHandlerBase]::new().jinit_UpKeyEventHandlerBase_0())
    }

    [void] initFields_UpKeyEventHandler() {
        $this.playerInputIdFactory = [LocalPlayerInputIdFactory]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [UpKeyEventHandler]::instance
        return $null
    }
    [object] getInstanceForDevice_1($deviceId) {
        $playerInputId = $this.playerInputIdFactory.getPlayerForDevice_1($deviceId)
        return [UpKeyEventHandler]::instanceArray[$playerInputId]
        return $null
    }
    [object] getInstanceForPlayer_1($playerInputId) {
        return [UpKeyEventHandler]::instanceArray[$playerInputId]
        return $null
    }
    [object] jinit_UpKeyEventHandler_0() {
        $this.jinit_UpKeyEventHandlerBase_0()
        $this.initFields_UpKeyEventHandler()
        return $this
    }
    [void] removeAllListeners_0() {
        ([UpKeyEventHandlerBase]$this).removeAllListeners_0()
        $index = [JR]::i32([UpKeyEventHandler]::instanceArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            [UpKeyEventHandler]::instanceArray[$index].removeAllListeners_0()
        }
    }
    [void] removeListenerSingleThreaded_1($eventListenerInterface) {
        ([UpKeyEventHandlerBase]$this).removeListenerSingleThreaded_1($eventListenerInterface)
        $index = [JR]::i32([UpKeyEventHandler]::instanceArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            [UpKeyEventHandler]::instanceArray[$index].removeListenerSingleThreaded_1($eventListenerInterface)
        }
    }
    [void] removeListener_1($eventListenerInterface) {
        ([UpKeyEventHandlerBase]$this).removeListener_1($eventListenerInterface)
        $index = [JR]::i32([UpKeyEventHandler]::instanceArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            [UpKeyEventHandler]::instanceArray[$index].removeListener_1($eventListenerInterface)
        }
    }
}


