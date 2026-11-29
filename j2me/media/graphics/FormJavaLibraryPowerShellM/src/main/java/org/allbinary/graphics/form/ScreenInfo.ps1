# Generated Code Do Not Modify
# package org.allbinary.graphics.form

class ScreenInfo : JObject {
    [object] $SMALL_WIDTH = 0
    [object] $SMALL_HEIGHT = 0
    [object] $MEDIUM_WIDTH = 0
    [object] $MEDIUM_HEIGHT = 0
    static [object] $instance = $null

    static ScreenInfo() {
        [ScreenInfo]::instance = [ScreenInfo]::new().jinit_ScreenInfo_0()
    }

    [void] initFields_ScreenInfo() {
        $this.SMALL_WIDTH = 320
        $this.SMALL_HEIGHT = 240
        $this.MEDIUM_WIDTH = 800
        $this.MEDIUM_HEIGHT = 600
    }

    [object] jinit_ScreenInfo_0() {
        $this.jinit_JObject_0()
        $this.initFields_ScreenInfo()
        return $this
    }
    static [object] getInstance_0() {
        return [ScreenInfo]::instance
        return $null
    }
}


