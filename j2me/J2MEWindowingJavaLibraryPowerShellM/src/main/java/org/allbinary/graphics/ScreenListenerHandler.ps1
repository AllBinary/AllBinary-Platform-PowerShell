# Generated Code Do Not Modify
# package org.allbinary.graphics

class ScreenListenerHandler : JObject {
    [object] $screenListenerInterface = $null
    static [object] $instance = $null

    static ScreenListenerHandler() {
        [ScreenListenerHandler]::instance = [ScreenListenerHandler]::new().jinit_ScreenListenerHandler_0()
    }

    [void] initFields_ScreenListenerHandler() {
        $this.screenListenerInterface = [ScreenEmptyListener]::new().jinit_ScreenEmptyListener_0()
    }

    [object] jinit_ScreenListenerHandler_0() {
        $this.jinit_JObject_0()
        $this.initFields_ScreenListenerHandler()
        return $this
    }
    static [object] getInstance_0() {
        return [ScreenListenerHandler]::instance
        return $null
    }
    [void] setListener_1($screenListenerInterface_l) {
        $this.screenListenerInterface = $screenListenerInterface_l
    }
    [void] fireWithState_1($isFullScreen) {
        $this.screenListenerInterface.onFullScreen_1($isFullScreen)
    }
    [void] fire_0() {
        $this.screenListenerInterface.onFullScreenDisplay_0()
    }
}


