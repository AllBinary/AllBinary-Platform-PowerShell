# Generated Code Do Not Modify
# package org.allbinary.game

class GameAdState : GameAdStateBase {
    static [string] $jinterfaces = ' VirtualKeyboardEventListenerInterface '

    [void] initFields_GameAdState() {
    }
    [object] jinit_GameAdState_1($adConfiguration) {
        $this.jinit_GameAdStateBase_1($adConfiguration)
        $this.initFields_GameAdState()
        [VirtualKeyboardEventHandler]::getInstance_0().addListenerInterface_1($this)
        return $this
    }
    [void] onVirtualKeyboardEvent_1($virtualKeyboardEvent) {
    }
    [void] onEvent_1($eventObject) {
        ([GameAdStateBase]$this).onEvent_1($eventObject)
    }
}


