# Generated Code Do Not Modify
# package org.allbinary.android.input.api1

class VirtualKeyboardAPI1 : VirtualKeyboard {
    static [string] $jinterfaces = ' VirtualKeyboardEventListenerInterface '
    static [object] $MIN_API = 1
    static [object] $MAX_API = 2

    [void] initFields_VirtualKeyboardAPI1() {
    }
    [object] jinit_VirtualKeyboardAPI1_1($activity) {
        $this.jinit_VirtualKeyboard_0()
        $this.initFields_VirtualKeyboardAPI1()
        return $this
    }
    [void] onVirtualKeyboardEvent_1($virtualKeyboardEvent) {
        ([VirtualKeyboard]$this).onVirtualKeyboardEvent_1($virtualKeyboardEvent)
    }
    [void] onEvent_1($eventObject) {
        ([VirtualKeyboard]$this).onEvent_1($eventObject)
    }
}


