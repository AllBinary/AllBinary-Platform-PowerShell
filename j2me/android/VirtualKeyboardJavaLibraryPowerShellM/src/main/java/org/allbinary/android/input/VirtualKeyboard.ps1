# Generated Code Do Not Modify
# package org.allbinary.android.input

class VirtualKeyboard : JObject {
    static [object] $NULL_VIRTUAL_KEYBOARD = $null

    static VirtualKeyboard() {
        [VirtualKeyboard]::NULL_VIRTUAL_KEYBOARD = [VirtualKeyboard]::new().jinit_VirtualKeyboard_0()
    }

    [void] initFields_VirtualKeyboard() {
    }

    [object] jinit_VirtualKeyboard_0() {
        $this.jinit_JObject_0()
        $this.initFields_VirtualKeyboard()
        return $this
    }
    [void] onEvent_1($eventObject) {
        [ForcedLogUtil]::log_2([EventStrings]::getInstance_0().PERFORMANCE_MESSAGE, $this)
    }
    [void] onVirtualKeyboardEvent_1($virtualKeyboardEvent) {
    }
    [void] forceHide_0() {
    }
    [void] hide_0() {
    }
}


