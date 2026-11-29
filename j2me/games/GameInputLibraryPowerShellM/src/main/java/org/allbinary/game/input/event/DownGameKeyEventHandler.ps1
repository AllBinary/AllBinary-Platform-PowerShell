# Generated Code Do Not Modify
# package org.allbinary.game.input.event

class DownGameKeyEventHandler : DownGameKeyEventHandlerBase {
    [object] $playerInputIdFactory = $null
    static [object] $instance = $null
    static [object] $instanceArray = $null

    static DownGameKeyEventHandler() {
        [DownGameKeyEventHandler]::instance = [DownGameKeyEventHandler]::new().jinit_DownGameKeyEventHandler_0()
        [DownGameKeyEventHandler]::instanceArray = [object[]]@([DownGameKeyEventHandlerBase]::new().jinit_DownGameKeyEventHandlerBase_0(), [DownGameKeyEventHandlerBase]::new().jinit_DownGameKeyEventHandlerBase_0(), [DownGameKeyEventHandlerBase]::new().jinit_DownGameKeyEventHandlerBase_0(), [DownGameKeyEventHandlerBase]::new().jinit_DownGameKeyEventHandlerBase_0(), [DownGameKeyEventHandlerBase]::new().jinit_DownGameKeyEventHandlerBase_0(), [DownGameKeyEventHandlerBase]::new().jinit_DownGameKeyEventHandlerBase_0())
    }

    [void] initFields_DownGameKeyEventHandler() {
        $this.playerInputIdFactory = [LocalPlayerInputIdFactory]::getInstance_0()
    }
    static [object] getInstance_0() {
        return [DownGameKeyEventHandler]::instance
        return $null
    }
    [object] getInstanceForDevice_1($deviceId) {
        $playerInputId = $this.playerInputIdFactory.getPlayerForDevice_1($deviceId)
        return [DownGameKeyEventHandler]::instanceArray[$playerInputId]
        return $null
    }
    [object] getInstanceForPlayer_1($playerInputId) {
        return [DownGameKeyEventHandler]::instanceArray[$playerInputId]
        return $null
    }
    [object] jinit_DownGameKeyEventHandler_0() {
        $this.jinit_DownGameKeyEventHandlerBase_0()
        $this.initFields_DownGameKeyEventHandler()
        return $this
    }
    [void] removeAllListeners_0() {
        ([DownGameKeyEventHandlerBase]$this).removeAllListeners_0()
        $index = [JR]::i32([DownGameKeyEventHandler]::instanceArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            [DownGameKeyEventHandler]::instanceArray[$index].removeAllListeners_0()
        }
    }
    [void] removeListenerSingleThreaded_1($eventListenerInterface) {
        ([DownGameKeyEventHandlerBase]$this).removeListenerSingleThreaded_1($eventListenerInterface)
        $index = [JR]::i32([DownGameKeyEventHandler]::instanceArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            [DownGameKeyEventHandler]::instanceArray[$index].removeListenerSingleThreaded_1($eventListenerInterface)
        }
    }
    [void] removeListener_1($eventListenerInterface) {
        ([DownGameKeyEventHandlerBase]$this).removeListener_1($eventListenerInterface)
        $index = [JR]::i32([DownGameKeyEventHandler]::instanceArray.Length - 1)
        for (; ($index -ge 0); $index--) {
            [DownGameKeyEventHandler]::instanceArray[$index].removeListener_1($eventListenerInterface)
        }
    }
}


