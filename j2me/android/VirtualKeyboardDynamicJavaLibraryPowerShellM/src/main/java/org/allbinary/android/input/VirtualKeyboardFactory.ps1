# Generated Code Do Not Modify
# package org.allbinary.android.input

class VirtualKeyboardFactory : JObject {
    static [object] $virtualKeyboard = $null

    static VirtualKeyboardFactory() {
        [VirtualKeyboardFactory]::virtualKeyboard = [VirtualKeyboard]::NULL_VIRTUAL_KEYBOARD
    }

    [void] initFields_VirtualKeyboardFactory() {
    }

    [object] jinit_VirtualKeyboardFactory_0() {
        $this.jinit_JObject_0()
        $this.initFields_VirtualKeyboardFactory()
        return $this
    }
    static [void] init_1($activity) {
        $SDK_VERSION = [AndroidInfoFactory]::getInstance_0().getVersion_0()
        if (($SDK_VERSION -le 2)) {
            [VirtualKeyboardFactory]::virtualKeyboard = [VirtualKeyboardAPI1]::new().jinit_VirtualKeyboardAPI1_1($activity)
        } else {
            [VirtualKeyboardFactory]::virtualKeyboard = [VirtualKeyboardAPI3]::new().jinit_VirtualKeyboardAPI3_1($activity)
        }
    }
    static [object] getInstance_0() {
        return [VirtualKeyboardFactory]::virtualKeyboard
        return $null
    }
}


