# Generated Code Do Not Modify
# package org.allbinary.game.input.event

class DownKeyEventHandler : DownKeyEventHandlerBase {
    [object] $playerInputIdFactory = $null
    static [object] $instance = $null
    static [object] $instanceArray = $null

    static DownKeyEventHandler() {
        [DownKeyEventHandler]::instance = [DownKeyEventHandler]::new().jinit_DownKeyEventHandler_0()
        [DownKeyEventHandler]::instanceArray = [object[]]@([DownKeyEventHandlerBase]::new().jinit_DownKeyEventHandlerBase_0(), [DownKeyEventHandlerBase]::new().jinit_DownKeyEventHandlerBase_0(), [DownKeyEventHandlerBase]::new().jinit_DownKeyEventHandlerBase_0(), [DownKeyEventHandlerBase]::new().jinit_DownKeyEventHandlerBase_0(), [DownKeyEventHandlerBase]::new().jinit_DownKeyEventHandlerBase_0(), [DownKeyEventHandlerBase]::new().jinit_DownKeyEventHandlerBase_0())
    }

    [void] initFields_DownKeyEventHandler() {
        $this.playerInputIdFactory = [LocalPlayerInputIdFactory]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [DownKeyEventHandler]::instance
        return $null
    }
    [object] getInstanceForDevice_1($deviceId) {
        $playerInputId = $this.playerInputIdFactory.getPlayerForDevice_1($deviceId)
        return [DownKeyEventHandler]::instanceArray[$playerInputId]
        return $null
    }
    [object] getInstanceForPlayer_1($playerInputId) {
        return [DownKeyEventHandler]::instanceArray[$playerInputId]
        return $null
    }
    [object] jinit_DownKeyEventHandler_0() {
        $this.jinit_DownKeyEventHandlerBase_0()
        $this.initFields_DownKeyEventHandler()
        return $this
    }
    [void] removeAllListeners_0() {
        ([DownKeyEventHandlerBase]$this).removeAllListeners_0()
        $index = [JR]::i32([DownKeyEventHandler]::instanceArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            [DownKeyEventHandler]::instanceArray[$index].removeAllListeners_0()
        }
    }
    [void] removeListenerSingleThreaded_1($eventListenerInterface) {
        ([DownKeyEventHandlerBase]$this).removeListenerSingleThreaded_1($eventListenerInterface)
        $index = [JR]::i32([DownKeyEventHandler]::instanceArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            [DownKeyEventHandler]::instanceArray[$index].removeListenerSingleThreaded_1($eventListenerInterface)
        }
    }
    [void] removeListener_1($eventListenerInterface) {
        ([DownKeyEventHandlerBase]$this).removeListener_1($eventListenerInterface)
        $index = [JR]::i32([DownKeyEventHandler]::instanceArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            [DownKeyEventHandler]::instanceArray[$index].removeListener_1($eventListenerInterface)
        }
    }
}


